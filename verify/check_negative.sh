#!/bin/bash
# Dauerhafte Negativkontrollen (Issue #915; Anregung: NegativeControls/ in pCwOrM/lean-tr-law): absichtlich falsche Aussagen,
# die Lean und die Prüfungen des Gates ablehnen müssen. Das Skript verlangt bei jeder Kontrolle einen FEHLSCHLAG (Exit ≠ 0
# UND die erwartete Meldung als Text); ein Erfolg oder eine andere Meldung ist ein Fehler des Skripts. So ist belegt, dass
# `decide`, `omega`, die Kernlogik-, Quellen- und Verweisprüfung nicht leer laufen, und eine spätere Änderung, die eine Prüfung
# aufweicht, schlägt hier an. Bei Erfolg „OK“; sonst Ausgang 1.
#
#   verify/check_negative.sh                  # alles
#   verify/check_negative.sh --nur-lean       # nur die Lean-Dateien unter NegativeControls/
#   verify/check_negative.sh --nur-ausserhalb # nur die Kontrollen außerhalb von Lean (Zitat, Quellen, Kernlogik, Verweise)
#
# 1. Lean (NegativeControls/*.lean, außerhalb der Bibliothek AustrianLawLean, nicht im Lake-Ziel; `lake build AustrianLawLean` baut
#    sie nicht): jede Datei einzeln mit `lake env lean -M 2048 -DwarningAsError=true` über tools/begrenzt.sh. Jede Datei nennt in
#    `-- ERWARTET: <Text>`-Zeilen, welche Meldungen Lean ausgeben muss (alle Zeilen, fester Text); fehlt eine, ist das ein Fehler.
#    Als Fehler zählt auch ein kaputter Import, ein unbekannter Bezeichner oder ein Speicher- oder Zeitabbruch: Dann ist die
#    Kontrolle selbst kaputt und würde sonst still als „abgelehnt“ gelten. Voraussetzung: `lake build AustrianLawLean` ist durch.
# 2. Außerhalb von Lean, ohne Netz: ein erfundenes Zitat muss tools/zitate.py melden (Normtext als Fixture, kein RIS-Zugriff);
#    in einer Kopie des Projekts (Temp-Verzeichnis, KEINE Projektdatei wird geändert) muss verify/check_sources.sh `native_decide`,
#    ein nicht importiertes Modul, eine Modultabelle, die nicht neu erzeugt wurde oder noch ZUORDNEN enthält, eine Dokumentnummer ohne Eintrag im Stand (stand/), ein altes stand.json, eine Norm in der Datei eines anderen Gesetzes, eine stille `Wertung := .ja` und eine neue
#    `Bool := true`-Voreinstellung ablehnen, und der Bau der Webseite (wie verify/check_links.sh) einen Verweis ins Leere.
#
# Für die Gegenprobe (Mutationstest) gibt es zwei Umgebungsvariablen: NEGATIV_DIR (anderes Verzeichnis mit Kontrollen statt
# NegativeControls) und NEGATIV_WURZEL (Projektwurzel, falls das Skript von woanders aufgerufen wird).
set -uo pipefail
WURZEL="${NEGATIV_WURZEL:-$(cd "$(dirname "$0")/.." && pwd)}"
cd "$WURZEL"
DIR="${NEGATIV_DIR:-NegativeControls}"
lean=1; aussen=1
for a in "$@"; do
  case "$a" in
    --nur-lean) aussen=0 ;;
    --nur-ausserhalb) lean=0 ;;
    *) echo "unbekannte Option: $a" >&2; exit 2 ;;
  esac
done
export PYTHONDONTWRITEBYTECODE=1   # keine __pycache__-Verzeichnisse im Projekt anlegen
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
fehler=0
anzahl=0
start=$SECONDS
# Meldungen, die zeigen, dass die Kontrolle selbst kaputt ist (nicht, dass sie die Aussage ablehnt).
KAPUTT='unknown (identifier|constant|namespace|module|package)|object file|unexpected token|excessive memory|deterministic timeout|maximum recursion|Traceback'

kopf() { printf '%-46s | %-40s | %s\n' "Kontrolle" "erwartet" "Ergebnis"; printf '%s\n' "------------------------------------------------------------------------------------------------------------"; }

# bewerte NAME "ERWARTET1<LF>ERWARTET2" EXIT AUSGABEDATEI
bewerte() {
  local name="$1" erwartet="$2" rc="$3" datei="$4" e fehlt="" kurz
  anzahl=$((anzahl + 1))
  kurz=$(printf '%s' "$erwartet" | head -n1 | cut -c1-40)
  if [ "$rc" = 0 ]; then
    printf '%-46s | %-40s | FEHLER: wurde fälschlich angenommen (Exit 0)\n' "$name" "$kurz"; fehler=1; return
  fi
  if [ "$rc" = 124 ]; then
    printf '%-46s | %-40s | FEHLER: Zeitüberschreitung\n' "$name" "$kurz"; fehler=1; return
  fi
  if grep -Eq "$KAPUTT" "$datei"; then
    printf '%-46s | %-40s | FEHLER: Kontrolle selbst kaputt (Exit %s)\n' "$name" "$kurz" "$rc"; sed -n '1,6p' "$datei" | sed 's/^/      /'; fehler=1; return
  fi
  while IFS= read -r e; do
    [ -z "$e" ] && continue
    grep -qF -- "$e" "$datei" || fehlt="$e"
  done <<< "$erwartet"
  if [ -n "$fehlt" ]; then
    printf '%-46s | %-40s | FEHLER: Exit %s, aber andere Meldung (fehlt: %s)\n' "$name" "$kurz" "$rc" "$fehlt"; sed -n '1,6p' "$datei" | sed 's/^/      /'; fehler=1; return
  fi
  printf '%-46s | %-40s | abgelehnt (Exit %s, Meldung gefunden)\n' "$name" "$kurz" "$rc"
}

kopf

# ---------------------------------------------------------------------------------------------------------------- 1. Lean
if [ "$lean" = 1 ]; then
  dateien=$(ls "$DIR"/*.lean 2>/dev/null | sort)
  if [ -z "$dateien" ]; then
    echo "FEHLER: keine Negativkontrollen in $DIR/"; fehler=1
  fi
  for f in $dateien; do
    erwartet=$(sed -n 's/^-- ERWARTET: *//p' "$f")
    name=$(basename "$f" .lean)
    if [ -z "$erwartet" ]; then
      anzahl=$((anzahl + 1)); printf '%-46s | %-40s | FEHLER: Zeile `-- ERWARTET: …` fehlt\n' "$name" "-"; fehler=1; continue
    fi
    timeout 300 tools/begrenzt.sh lake env lean -M 2048 -DwarningAsError=true "$f" > "$TMP/aus.txt" 2>&1
    bewerte "$name" "$erwartet" "$?" "$TMP/aus.txt"
  done
fi

# ------------------------------------------------------------------------------------------------------ 2. außerhalb von Lean
if [ "$aussen" = 1 ]; then
  PY=python3
  if ! python3 -c "import markdown, pygments" 2>/dev/null; then
    PY="uv run --no-project --with markdown==3.7 --with pygments==2.21.0 python"
  fi

  # 2a. Zitat: tools/zitate.py mit festem Normtext (ohne RIS-Zugriff, ohne Zwischenspeicher).
  cat > "$TMP/zitat_richtig.txt" <<'EOF'
Quelle NOR12345678.
* § 22 Abs 1 KStG: „Die Körperschaftsteuer beträgt für die Kalenderjahre ab 2024 23% des Einkommens.“
EOF
  sed 's/23%/24%/' "$TMP/zitat_richtig.txt" > "$TMP/zitat_falsch.txt"
  cat > "$TMP/zitat.py" <<'EOF'
import sys
from pathlib import Path
sys.path.insert(0, "tools")
import zitate
zitate.text = lambda nr: "§ 22. (1) Die Körperschaftsteuer beträgt für die Kalenderjahre ab 2024 23% des Einkommens."
sys.exit(1 if zitate.pruefen(Path(sys.argv[1])) else 0)
EOF
  python3 "$TMP/zitat.py" "$TMP/zitat_richtig.txt" > "$TMP/aus.txt" 2>&1
  if [ "$?" != 0 ]; then
    anzahl=$((anzahl + 1)); echo "FEHLER: Grundprobe zitate.py: ein richtiges Zitat wird abgelehnt (Fixture oder Werkzeug kaputt)"; sed -n '1,4p' "$TMP/aus.txt" | sed 's/^/      /'; fehler=1
  fi
  python3 "$TMP/zitat.py" "$TMP/zitat_falsch.txt" > "$TMP/aus.txt" 2>&1
  bewerte "zitate.py: erfundenes Zitat (23% -> 24%)" "nicht im RIS-Text gefunden" "$?" "$TMP/aus.txt"

  # 2b. Kopie des Projekts im Temp-Verzeichnis für Quellen-, Kernlogik- und Verweisprüfung (die Projektdateien bleiben unberührt).
  K="$TMP/kopie"
  mkdir "$K"
  tar --exclude=./.git --exclude=./.lake --exclude=./paket --exclude=./.ris-cache --exclude=./.richtlinien-cache --exclude=./.claude --exclude=./NegativeControls \
      -cf - . | tar -xf - -C "$K"
  W="AustrianLawLean/Grundlagen/Wertung.lean"
  G="AustrianLawLean/GebG/Eingaben.lean"
  R="quellen/richtlinien/bmf-findok.json"
  zurueck() { cp "$WURZEL/$W" "$K/$W"; cp "$WURZEL/$G" "$K/$G"; cp "$WURZEL/$R" "$K/$R"; rm -f "$K/AustrianLawLean/Grundlagen/NichtImportiert.lean" "$K/stand.json"
              rm -rf "$K/stand"; cp -r "$WURZEL/stand" "$K/stand"; }

  ( cd "$K" && verify/check_sources.sh ) > "$TMP/aus.txt" 2>&1
  if [ "$?" != 0 ]; then
    anzahl=$((anzahl + 1)); echo "FEHLER: Grundprobe check_sources.sh in der Kopie schlägt fehl (Kopie unvollständig?)"; sed -n '1,6p' "$TMP/aus.txt" | sed 's/^/      /'; fehler=1
  fi

  printf '\nexample : 1 + 1 = 2 := by native_decide\n' >> "$K/$W"
  ( cd "$K" && verify/check_sources.sh ) > "$TMP/aus.txt" 2>&1
  bewerte "check_sources.sh: native_decide" "verbotene Option oder verbotener Befehl" "$?" "$TMP/aus.txt"; zurueck

  printf 'import AustrianLawLean.Grundlagen.Wertung\n' > "$K/AustrianLawLean/Grundlagen/NichtImportiert.lean"
  ( cd "$K" && verify/check_sources.sh ) > "$TMP/aus.txt" 2>&1
  bewerte "check_sources.sh: Modul nicht importiert" "nicht in AustrianLawLean.lean importiert: AustrianLawLean.Grundlagen.NichtImportiert" "$?" "$TMP/aus.txt"; zurueck

  sed -i 's/^-- Modultabelle: /-- Modultabelle: geändert, ohne neu zu erzeugen, /' "$K/$W"
  ( cd "$K" && verify/check_sources.sh ) > "$TMP/aus.txt" 2>&1
  bewerte "check_sources.sh: Modultabelle nicht neu erzeugt" "site/module.md entspricht nicht der erzeugten Fassung" "$?" "$TMP/aus.txt"; zurueck

  sed -i 's/^-- Modultabelle: .* | /-- Modultabelle: ZUORDNEN | /' "$K/$W"
  ( cd "$K" && verify/check_sources.sh ) > "$TMP/aus.txt" 2>&1
  bewerte "check_sources.sh: Modultabelle mit ZUORDNEN" "enthält noch den Platzhalter ZUORDNEN" "$?" "$TMP/aus.txt"; zurueck

  printf '\n-- zitiert NOR99999999\n' >> "$K/$W"
  ( cd "$K" && verify/check_sources.sh ) > "$TMP/aus.txt" 2>&1
  bewerte "check_sources.sh: Dokumentnummer ohne Stand" "zitierte Fassung NOR99999999 fehlt in stand/" "$?" "$TMP/aus.txt"; zurueck

  printf '{}\n' > "$K/stand.json"
  ( cd "$K" && verify/check_sources.sh ) > "$TMP/aus.txt" 2>&1
  bewerte "check_sources.sh: altes stand.json wieder da" "stand.json gibt es nicht mehr" "$?" "$TMP/aus.txt"; zurueck

  # eine Norm des ABGB in die Datei des StGB verschoben: gehört nicht dorthin
  python3 - "$K/stand" <<'EOF2'
import json, sys
from pathlib import Path
d = Path(sys.argv[1])
a, b = d / "ABGB-10001622.json", d / "StGB-10002296.json"
ja, jb = json.loads(a.read_text(encoding="utf-8")), json.loads(b.read_text(encoding="utf-8"))
jb["normen"].append(ja["normen"].pop(0))
for f, j in ((a, ja), (b, jb)):
    f.write_text(json.dumps(j, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
EOF2
  ( cd "$K" && verify/check_sources.sh ) > "$TMP/aus.txt" 2>&1
  bewerte "check_sources.sh: Norm in der Datei eines anderen Gesetzes" "Einträge gehören in andere Dateien" "$?" "$TMP/aus.txt"; zurueck

  printf '\nstructure NegativeKontrolle where\n  w : Wertung := .ja\n' >> "$K/$W"
  ( cd "$K" && verify/check_sources.sh ) > "$TMP/aus.txt" 2>&1
  bewerte "kernlogik.py: stille Wertung := .ja" "stille Wertung als Voreinstellung" "$?" "$TMP/aus.txt"; zurueck

  printf '\nstructure NegativeKontrolle where\n  b : Bool := true\n' >> "$K/$W"
  ( cd "$K" && verify/check_sources.sh ) > "$TMP/aus.txt" 2>&1
  bewerte "kernlogik.py: neue Bool := true-Voreinstellung" "neue stille \`Bool := true/false\`-Voreinstellung" "$?" "$TMP/aus.txt"; zurueck

  printf '\nstructure NegativeKontrolle where\n  flag : Option Bool := none\n' >> "$K/$W"
  ( cd "$K" && verify/check_sources.sh ) > "$TMP/aus.txt" 2>&1
  bewerte "kernlogik.py: neue Option Bool := none" "neue stille \`Option … := none\`-Voreinstellung" "$?" "$TMP/aus.txt"; zurueck

  printf '\n-- zitiert EStR 2000 Rz 9999\n' >> "$K/$W"
  ( cd "$K" && verify/check_sources.sh ) > "$TMP/aus.txt" 2>&1
  bewerte "richtlinien_gate.py: Fundstelle ohne Register" "zitierte Richtlinienstelle EStR 2000 Rz 9999 fehlt in quellen/richtlinien/" "$?" "$TMP/aus.txt"; zurueck

  python3 -c 'import pathlib, re; p=pathlib.Path("'"$K/$R"'"); p.write_text(re.sub(r"\"abgerufen\":\s*\"[^\"]+\"", "\"abgerufen\": \"2099-01-01\"", p.read_text(encoding="utf-8"), count=1), encoding="utf-8")'
  ( cd "$K" && verify/check_sources.sh ) > "$TMP/aus.txt" 2>&1
  bewerte "richtlinien_gate.py: Abrufdatum in Zukunft" "liegt in der Zukunft" "$?" "$TMP/aus.txt"; zurueck

  printf '\ndef negativeStelle : Richtlinie.Stelle where\n  id := "bmf-findok/estr-2000/rz-6639"\n  richtlinie := "EStR 2000"\n  rz := "6639"\n  fassung := ⟨2026, 4, 21⟩\n  abgerufen := ⟨2020, 1, 1⟩\n' >> "$K/$W"
  ( cd "$K" && verify/check_sources.sh ) > "$TMP/aus.txt" 2>&1
  bewerte "richtlinien_gate.py: Stelle weicht vom Register ab" "abgerufen ist '2020-01-01', das Register hat" "$?" "$TMP/aus.txt"; zurueck

  sed -i 's/Die einfache Eingabengebühr beträgt 14,30 Euro/Die einfache Eingabengebühr beträgt 14,40 Euro/' "$K/$G"
  ( cd "$K" && verify/check_sources.sh ) > "$TMP/aus.txt" 2>&1
  bewerte "richtlinien_gate.py: verfälschtes Richtlinienzitat" "Richtlinienzitat weicht vom Register ab (GebR 2025 Rz 440)" "$?" "$TMP/aus.txt"; zurueck

  # 2c. Verweis ins Leere: Bau der Webseite wie in verify/check_links.sh, mit einem Namen in Code-Schrift, den es nicht gibt.
  timeout 300 tools/begrenzt.sh lake env lean --run verify/ApiIndex.lean > "$TMP/api-index.tsv" 2> "$TMP/aus.txt"
  if [ "$?" != 0 ]; then
    anzahl=$((anzahl + 1)); echo "FEHLER: API-Index lässt sich nicht erzeugen (lake build AustrianLawLean fehlt?)"; sed -n '1,4p' "$TMP/aus.txt" | sed 's/^/      /'; fehler=1
  else
    printf '\nSiehe `Grundlagen.Datum.gibtEsNichtNegativkontrolle`.\n' >> "$K/site/was-lean-beweist.md"
    ( cd "$K" && $PY site/build.py --check-only --api-index "$TMP/api-index.tsv" --ausprobieren verify/snapshots/pruefungen >/dev/null ) > "$TMP/aus.txt" 2>&1
    bewerte "check_links.sh (build.py): Verweis ins Leere" "gibtEsNichtNegativkontrolle\` gibt es in der API nicht" "$?" "$TMP/aus.txt"
  fi
fi

echo
if [ "$fehler" = 0 ]; then
  echo "OK: Negativkontrollen ($anzahl Kontrollen, alle abgelehnt, $((SECONDS - start)) s)"
else
  echo "FEHLER: mindestens eine Negativkontrolle verhält sich anders als erwartet (siehe oben; $anzahl Kontrollen)"
fi
exit "$fehler"
