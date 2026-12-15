#!/usr/bin/env python3
"""Tests für `tools/mutiere.py` ohne Lean: Mutationsarten, Bereiche der Deklarationen, Zählkriterium.

Aufruf: `python3 verify/test_mutiere.py`.
"""

from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import mutiere  # noqa: E402

SRC = '''namespace Probe

inductive Art where
  | gewoehnlich
  | markt
  | papier (n : Nat)
  deriving DecidableEq

/-- Grenze. -/
def zulaessig (faellig angedroht : Bool) (monate : Nat) : Bool :=
  faellig && (if angedroht then decide (1 ≤ monate) else false)

/-- Art. -/
def art (a : Art) : Option Bool :=
  match a with
  | .gewoehnlich => some true
  | .markt => none
  | .papier _ => some false

def standard (markt : Bool) : Art :=
  if markt then .markt else .gewoehnlich

/-- **Befund:** Grenze bei einem Monat. -/
theorem ein_monat : zulaessig true true 1 = true := rfl

theorem null_monate : zulaessig true true 0 = false := rfl

end Probe
'''

fehler = 0


def pruefe(b: bool, was: str) -> None:
    global fehler
    if not b:
        fehler += 1
        print("FEHLER:", was)


ms = mutiere.mutanten(SRC)
arten = {m.art for m in ms}
for a in ("zahl+1", "zahl-1", "vergleich", "verknuepfung", "negation", "wertung", "option", "zweige", "konstruktor"):
    pruefe(a in arten, f"Mutationsart {a} fehlt: {sorted(arten)}")
pruefe(all(m.dekl in ("zulaessig", "art", "standard") for m in ms), "nur Definitionen werden mutiert")
pruefe(not any("ein_monat" in m.neu or "null_monate" in m.neu for m in ms), "Sätze bleiben unverändert")
pruefe(not any("=>" in m.alt and m.alt.split("=>")[0] != m.neu.split("=>")[0] for m in ms),
       "keine Mutation im Muster eines match-Zweigs")
pruefe(any(m.neu.strip() == "if markt then .gewoehnlich else .markt" for m in ms), "Zweige tauschen")
pruefe(not any(".papier" in m.neu.split("=>")[-1] for m in ms if m.art == "konstruktor"),
       "Konstruktor nur gegen einen mit gleich vielen Argumenten")
pruefe(any(m.neu.strip() == "faellig && (if angedroht then decide (1 < monate) else false)" for m in ms), "≤ → <")
pruefe(any(m.neu.strip() == "faellig || (if angedroht then decide (1 ≤ monate) else false)" for m in ms), "&& → ||")

d = mutiere.deklarationen(SRC.split("\n"))
bereich = {x.name: (x.start, x.ende) for x in d}
doc = SRC.split("\n").index("/-- **Befund:** Grenze bei einem Monat. -/") + 1
pruefe(bereich["ein_monat"][0] == doc, f"Docstring gehört zum Satz: {bereich['ein_monat']}")

m = mutiere.Mutant(0, "x", 11, "zulaessig", "", "")
mutiere.auswerten(m, [doc], d)
pruefe(m.status == "getoetet" and m.gebrochen == ["ein_monat"], f"Fehler im Satz: {m.status} {m.gebrochen}")
mutiere.auswerten(m, [11, doc + 1], d)
pruefe(m.status == "ungueltig", "Fehler in einer Definition: ungültig, nicht getötet")
mutiere.auswerten(m, [], d)
pruefe(m.status == "ueberlebt", "kein Fehler: überlebt")
mutiere.auswerten(m, [-1], d)
pruefe(m.status == "ungueltig", "Abbruch ohne Zeile: ungültig")

print("OK: mutiere" if fehler == 0 else f"{fehler} Fehler")
sys.exit(1 if fehler else 0)
