#!/bin/bash
# Führt einen Befehl (meist lake oder lean) mit Speichergrenze aus, damit ein entgleister Beweis
# (großes `decide`, `omega` mit vielen Divisionen) nicht die ganze Maschine in den Swap treibt.
#
#   tools/begrenzt.sh lake build AustrianLawLean --wfail
#   tools/begrenzt.sh lake env lean -M 2048 paket/tmp-xy/Test.lean
#
# Grenze für den ganzen Befehl samt Kindprozessen: BEGRENZT_MAX (Standard 8G), kein Swap.
# Zusätzlich setzt lakefile.toml für jede Datei `-M` (Lean bricht dann mit „excessive memory
# consumption“ ab statt weiterzurechnen). Ohne systemd läuft der Befehl mit `ulimit -v` auf
# `max(4 · BEGRENZT_MAX, 32G)` (virtueller Speicher; eine engere Grenze verhindert bei Lean
# das Anlegen von Threads, Issue #902) bzw. unter `CI=true` ohne `ulimit -v`.
set -u
MAX="${BEGRENZT_MAX:-8G}"
if command -v systemd-run >/dev/null && systemd-run --user --scope -q true 2>/dev/null; then
  exec systemd-run --user --scope -q -p MemoryMax="$MAX" -p MemorySwapMax=0 "$@"
elif [ "${CI:-}" = "true" ]; then
  echo "begrenzt.sh: ohne systemd-run --user (CI=true); keine ulimit-v-Grenze gesetzt" >&2
  exec "$@"
else
  BYTES=$(numfmt --from=iec "$MAX")
  VKB=$(((BYTES / 1024) * 4))
  MIN_VKB=$((32 * 1024 * 1024))
  if [ "$VKB" -lt "$MIN_VKB" ]; then
    VKB=$MIN_VKB
  fi
  echo "begrenzt.sh: ohne systemd-run --user; nutze ulimit -v $((VKB / 1024 / 1024))G (virtueller Speicher) statt MemoryMax=$MAX" >&2
  ulimit -v "$VKB"
  exec "$@"
fi
