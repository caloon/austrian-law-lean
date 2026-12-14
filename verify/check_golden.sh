#!/bin/bash
# Vergleichsrechnungen (Golden Vectors, Issue #914; Anregung: „Differential Golden Vectors“ in pCwOrM/lean-tr-law):
# Lean-Funktionen gegen eine unabhängige Python-Rechnung, Zeile für Zeile, exakt.
#
# Das Verfahren hat mehrere Module (je ein Paar aus Lean-Programm und Python-Rechnung in `verify/golden/`, Liste `MODULE` unten):
#   datum   DatumJahre.lean  gegen datum_ref.py         Datum, Fristen, Fristende (Schritt 1 von #914)
#   partg   GeldPartG.lean   gegen geld_partg_ref.py    Valorisierung nach § 14 Abs 2 PartG (Geld, Schritt 3)
#   ampfg   GeldAMPFG.lean   gegen geld_ampfg_ref.py    Arbeitslosenversicherungsbeitrag, Staffel § 2a und Übergang § 11 Abs 6 AMPFG
# Alle Module laufen durch dieselbe Vergleichsroutine (unten); jede Zeile der Tabellen bekommt das Kürzel ihres Moduls als erste Spalte.
# Geld wird in ganzen Cent gerechnet (Python mit `fractions`, nie mit Gleitkommazahlen); Zeilenarten und Raster stehen im Kopf der jeweiligen
# Lean-Datei.
#
# Das Datum-Modul: Für ein festes Raster von Eingaben gibt `verify/golden/DatumJahre.lean` (per `lake env lean --run`) die Ergebnisse der
# Lean-Funktionen als Tabelle (TSV) aus: Schaltjahre, Wochentag, Folge- und Vortag, Fristen nach Tagen, Wochen, Monaten und Jahren
# (`Grundlagen.Datum`, § 902 ABGB, § 32 AVG: 29. Februar, Monatsenden, Jahrhundertjahre 2100 und 2400), die Schranken für Jahresfristen
# (`Grundlagen.DatumJahre`), Ostern und die Feiertage des § 7 ARG und das Fristende an Samstag, Sonntag, Feiertag, Karfreitag und
# 24. Dezember nach § 903 ABGB, Art 5 EuFrÜb, § 33 AVG und § 126 ZPO (`Grundlagen.Fristende`). `verify/golden/datum_ref.py` rechnet
# dieselbe Tabelle aus dem Gesetzestext, mit `datetime` und `calendar` der Standardbibliothek. Dieses Skript vergleicht beide und
# bricht bei jeder Abweichung mit Ausgang 1 ab (die ersten 10 Abweichungen stehen in der Ausgabe). Das fängt Fehler, die weder Beispiele
# noch Mutationstests im selben Modell finden, weil beide dieselbe Annahme teilen.
#
# WICHTIG, damit das Verfahren etwas wert ist: Die Python-Rechnung muss UNABHÄNGIG geschrieben sein, aus dem Gesetzestext und nicht
# aus dem Lean-Code übersetzt. Sie darf Lean nicht nachbilden (auch keine Formeln wie `(k + 3) / 4` übernehmen), sonst prüft sie nur
# die Übersetzung. Jede Regel in den `*_ref.py` nennt die Norm mit Wortlaut; was nicht im Gesetz steht (Annahmen des Modells, etwa Rundung des Beitrags auf Cent), ist dort ausdrücklich als Annahme gekennzeichnet. Stimmen beide nicht überein, entscheidet der Wortlaut
# im RIS (`python3 tools/ris.py "<Gesetz>" § <Nr>`), nicht das Skript: Weder Lean noch Python „haben recht“, bevor die Norm gelesen ist.
#
# Ausnahmen: `verify/golden/ausnahmen.tsv` (Tabulator-Spalten: Schlüssel, Lean-Ergebnis, Python-Ergebnis, Begründung). Der Schlüssel
# ist das Modulkürzel und die Zeile ohne das Ergebnis, die Spalten durch `|` verbunden (`datum|F|2026-04-03|art5_kf_ja`). Eine Ausnahme gilt nur für eine
# BELEGTE Abweichung (dokumentierte Lesart, Fundstelle in der Begründung) und nur, solange beide Ergebnisse genau so lauten; sie darf
# nicht veralten (eine Ausnahme ohne Abweichung ist ein Fehler). Ein Fund ohne Beleg ist ein Issue, keine Ausnahme.
#
#   verify/check_golden.sh              # Tabellen erzeugen und vergleichen
#   verify/check_golden.sh --behalten   # dazu die beiden Tabellen in golden-lean.tsv und golden-ref.tsv im Arbeitsverzeichnis lassen
#
# Voraussetzung: `lake build AustrianLawLean` ist durch. Laufzeit etwa 20 Sekunden, ändert keine Projektdatei. Für Mutationstests
# gibt es zwei Umgebungsvariablen: GOLDEN_DIR (anderes Verzeichnis mit allen Lean-Programmen und Python-Skripten der Liste und ausnahmen.tsv) und
# GOLDEN_WURZEL (Projektwurzel mit `lake`, falls das Skript von woanders aufgerufen wird).
set -uo pipefail
WURZEL="${GOLDEN_WURZEL:-$(cd "$(dirname "$0")/.." && pwd)}"
cd "$WURZEL"
DIR="${GOLDEN_DIR:-verify/golden}"
behalten=0
for a in "$@"; do
  case "$a" in
    --behalten) behalten=1 ;;
    *) echo "Aufruf: $0 [--behalten]" >&2; exit 2 ;;
  esac
done
export PYTHONDONTWRITEBYTECODE=1   # keine __pycache__-Verzeichnisse im Projekt anlegen
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
start=$SECONDS

# Die Module: Kürzel, Lean-Programm, Python-Rechnung (beide in $DIR)
MODULE=("datum:DatumJahre.lean:datum_ref.py" "partg:GeldPartG.lean:geld_partg_ref.py" "ampfg:GeldAMPFG.lean:geld_ampfg_ref.py")
: > "$TMP/lean.tsv"; : > "$TMP/ref.tsv"
for m in "${MODULE[@]}"; do
  IFS=: read -r kuerzel leandatei pydatei <<< "$m"
  # 1. Lean: die Ergebnisse der Lean-Funktionen (Meldungen von Lean gehen auf die Standardausgabe; bei Ausgang ≠ 0 ist das Programm kaputt)
  if ! tools/begrenzt.sh lake env lean --run "$DIR/$leandatei" > "$TMP/lean-$kuerzel.tsv" 2> "$TMP/lean.err"; then
    echo "FEHLER: das Lean-Programm $DIR/$leandatei schlägt fehl (kein Vergleich möglich):" >&2
    head -n 20 "$TMP/lean-$kuerzel.tsv" "$TMP/lean.err" >&2
    exit 1
  fi
  # 2. Python: die unabhängige Rechnung
  if ! python3 -I "$DIR/$pydatei" > "$TMP/ref-$kuerzel.tsv" 2> "$TMP/ref.err"; then
    echo "FEHLER: die Python-Rechnung $DIR/$pydatei schlägt fehl (kein Vergleich möglich):" >&2
    head -n 20 "$TMP/ref.err" >&2
    exit 1
  fi
  if [ ! -s "$TMP/lean-$kuerzel.tsv" ] || [ ! -s "$TMP/ref-$kuerzel.tsv" ]; then
    echo "FEHLER: leere Tabelle im Modul $kuerzel ($leandatei / $pydatei)" >&2
    exit 1
  fi
  # Modulkürzel als erste Spalte, damit sich Zeilenarten verschiedener Module nicht überschneiden
  awk -v m="$kuerzel" '{ print m "\t" $0 }' "$TMP/lean-$kuerzel.tsv" >> "$TMP/lean.tsv"
  awk -v m="$kuerzel" '{ print m "\t" $0 }' "$TMP/ref-$kuerzel.tsv" >> "$TMP/ref.tsv"
done
[ "$behalten" = 1 ] && cp "$TMP/lean.tsv" golden-lean.tsv && cp "$TMP/ref.tsv" golden-ref.tsv

# 3. Vergleich: Schlüssel = alle Spalten außer der letzten; fehlende, überzählige und abweichende Zeilen sind Fehler (außer belegte Ausnahmen)
ausnahmen="$DIR/ausnahmen.tsv"
[ -f "$ausnahmen" ] || ausnahmen=/dev/null
awk -F'\t' -v MAXZEIGEN=10 '
  function schluessel(   i, s) { s = $1; for (i = 2; i < NF; i++) s = s "|" $i; return s }
  FILENAME == AUSN {
    if ($0 ~ /^#/ || $0 ~ /^[ \t]*$/) next
    if (NF < 4) { printf "FEHLER: Ausnahme ohne Begründung (vier Spalten nötig): %s\n", $0; kaputt = 1; next }
    ausn_lean[$1] = $2; ausn_py[$1] = $3; ausn_da[$1] = 1; next
  }
  FILENAME == REF { nref++; k = schluessel(); if (k in ref) { printf "FEHLER: doppelte Zeile in der Python-Tabelle: %s\n", k; kaputt = 1 } ref[k] = $NF; ordnung[nref] = k; next }
  FILENAME == LEAN { nlean++; k = schluessel(); if (k in lean) { printf "FEHLER: doppelte Zeile in der Lean-Tabelle: %s\n", k; kaputt = 1 } lean[k] = $NF; lordnung[nlean] = k; next }
  function melde(text) { abw++; if (abw <= MAXZEIGEN) print "  " text }
  END {
    for (i = 1; i <= nref; i++) {
      k = ordnung[i]
      if (!(k in lean)) { melde(sprintf("%s: fehlt in Lean (Python: %s)", k, ref[k])); continue }
      split(k, teile, "|"); modul = teile[1]; anzahl[modul]++
      if (lean[k] == ref[k]) { gleich_ok++; gleich_modul[modul]++; continue }
      if ((k in ausn_da) && ausn_lean[k] == lean[k] && ausn_py[k] == ref[k]) { ausgenommen++; ausn_benutzt[k] = 1; continue }
      melde(sprintf("%s: Lean = %s, Python = %s%s", k, lean[k], ref[k], (k in ausn_da) ? "  (Ausnahme listet andere Ergebnisse)" : ""))
    }
    for (i = 1; i <= nlean; i++) { k = lordnung[i]; if (!(k in ref)) melde(sprintf("%s: fehlt in Python (Lean: %s)", k, lean[k])) }
    for (k in ausn_da) if (!(k in ausn_benutzt)) { veraltet++; printf "FEHLER: Ausnahme veraltet (keine Abweichung mehr oder andere Ergebnisse): %s\n", k }
    if (nref == 0 || nlean == 0) { print "FEHLER: leere Tabelle"; kaputt = 1 }
    for (m in anzahl) printf "  Modul %s: %d Fälle, %d gleich\n", m, anzahl[m], gleich_modul[m]
    printf "%d Fälle in der Python-Tabelle, %d in der Lean-Tabelle, %d gleich, %d belegte Ausnahmen, %d Abweichungen\n", nref, nlean, gleich_ok, ausgenommen, abw
    if (abw > MAXZEIGEN) printf "  ... und %d weitere Abweichungen\n", abw - MAXZEIGEN
    exit (abw > 0 || veraltet > 0 || kaputt) ? 1 : 0
  }' AUSN="$ausnahmen" REF="$TMP/ref.tsv" LEAN="$TMP/lean.tsv" "$ausnahmen" "$TMP/ref.tsv" "$TMP/lean.tsv"
rc=$?
dauer=$((SECONDS - start))
if [ "$rc" = 0 ]; then
  echo "OK: Lean und die unabhängige Python-Rechnung stimmen überein (${dauer} s)"
else
  echo "FEHLER: Lean und die Python-Rechnung weichen ab (${dauer} s). Erst die Norm im RIS lesen (python3 tools/ris.py \"<Gesetz>\" § <Nr>), dann entscheiden:" >&2
  echo "Fehler im Lean-Modell (korrigieren), Fehler in der Python-Rechnung (korrigieren, aber nicht aus Lean abschreiben) oder belegte Lesart (verify/golden/ausnahmen.tsv)." >&2
  exit 1
fi
