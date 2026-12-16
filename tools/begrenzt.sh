#!/bin/bash
# Führt einen Befehl (meist lake oder lean) mit Speichergrenze aus, damit ein entgleister Beweis
# (großes `decide`, `omega` mit vielen Divisionen) nicht die ganze Maschine in den Swap treibt.
#
#   tools/begrenzt.sh lake build AustrianLawLean --wfail
#   tools/begrenzt.sh lake env lean -M 2048 paket/tmp-xy/Test.lean
#
# Grenze für den ganzen Befehl samt Kindprozessen: BEGRENZT_MAX (Standard 8G), kein Swap.
# Zusätzlich setzt lakefile.toml für jede Datei `-M` (Lean bricht dann mit „excessive memory
# consumption“ ab statt weiterzurechnen).
#
# Ohne `systemd-run --user` (z. B. GitHub-Runner) gibt es kein MemoryMax; dann läuft der Befehl
# mit `ulimit -v` auf `max(4 · BEGRENZT_MAX, 32G)`. Das ist virtueller Speicher, nicht der echte
# Verbrauch: Lean reserviert viel Adressraum, eine engere Grenze verhindert das Anlegen von
# Threads (Issue #902). Die Untergrenze 32G gilt also bewusst auch bei kleinerem BEGRENZT_MAX
# (Entscheidung Harald, 16. 12. 2026); den eigentlichen Schutz liefert dort `-M` aus lakefile.toml.
# Auch unter `CI=true` gilt dieselbe Grenze. Schlägt `ulimit -v` fehl oder ist BEGRENZT_MAX
# ungültig, bricht das Skript mit Fehler ab.
set -u
MAX="${BEGRENZT_MAX:-8G}"
if command -v systemd-run >/dev/null && systemd-run --user --scope -q true 2>/dev/null; then
  exec systemd-run --user --scope -q -p MemoryMax="$MAX" -p MemorySwapMax=0 "$@"
fi
BYTES=$(numfmt --from=iec "$MAX" 2>/dev/null) || {
  echo "begrenzt.sh: ungültiger Wert BEGRENZT_MAX='$MAX' (erwartet z. B. 8G, 512M)" >&2
  exit 2
}
VKB=$(((BYTES / 1024) * 4))
MIN_VKB=$((32 * 1024 * 1024))
if [ "$VKB" -lt "$MIN_VKB" ]; then
  VKB=$MIN_VKB
fi
if ! ulimit -v "$VKB" 2>/dev/null; then
  echo "begrenzt.sh: ulimit -v $((VKB / 1024 / 1024))G ließ sich nicht setzen (Hardlimit niedriger?); Abbruch, Befehl nicht gestartet" >&2
  exit 3
fi
echo "begrenzt.sh: ohne systemd-run --user; ulimit -v $((VKB / 1024 / 1024))G (virtueller Speicher) statt MemoryMax=$MAX" >&2
exec "$@"
