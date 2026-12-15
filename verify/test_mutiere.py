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

# Paket 28 (Pilot): Datumskonstanten, vertauschte Argumente, Tausch gleich getypter Funktionen, Listen, Definitionen
# durch Fallunterscheidung ohne `:=`. Vorher hatten solche Definitionen keinen einzigen Mutanten.
SRC28 = '''namespace Probe

def Datum.lt (a b : Datum) : Bool := a.jahr < b.jahr
def Datum.le (a b : Datum) : Bool := a.jahr ≤ b.jahr

def inkrafttreten : Datum := ⟨1984, 7, 1⟩

def nach (d : Datum) : Bool := Datum.lt inkrafttreten d

def paragraphen : List Nat := [27, 28, 29]

def fristbeginn : Nat → Bool
  | 0 => true
  | n + 1 => n + 2 > 3

theorem t : nach ⟨1985, 1, 1⟩ = true := rfl

end Probe
'''
ms = mutiere.mutanten(SRC28)
neu_von = lambda dekl, art: {m.neu.strip() for m in ms if m.dekl == dekl and m.art == art}  # noqa: E731
pruefe(neu_von("inkrafttreten", "datum-1") == {"def inkrafttreten : Datum := ⟨1984, 6, 30⟩", "def inkrafttreten : Datum := ⟨1983, 7, 1⟩"},
       f"Datum −1 Tag / −1 Jahr: {neu_von('inkrafttreten', 'datum-1')}")
pruefe("def inkrafttreten : Datum := ⟨1984, 7, 2⟩" in neu_von("inkrafttreten", "datum+1"), "Datum +1 Tag")
pruefe(not any(m.dekl == "inkrafttreten" and m.art.startswith("zahl") for m in ms), "Datum nicht als einzelne Zahlen")
pruefe("def nach (d : Datum) : Bool := Datum.lt d inkrafttreten" in neu_von("nach", "argumente"), "Argumente tauschen")
pruefe("def nach (d : Datum) : Bool := Datum.le inkrafttreten d" in neu_von("nach", "funktion"), "Datum.lt → Datum.le")
pruefe(neu_von("paragraphen", "liste") == {"def paragraphen : List Nat := [28, 29]", "def paragraphen : List Nat := [27, 28]"},
       f"Liste: {neu_von('paragraphen', 'liste')}")
f = [m for m in ms if m.dekl == "fristbeginn"]
pruefe(any(m.neu.strip() == "| 0 => false" for m in f) and any(m.neu.strip() == "| n + 1 => n + 2 ≥ 3" for m in f),
       f"Fallunterscheidung ohne := wird mutiert: {[m.neu.strip() for m in f]}")
pruefe(all(m.alt.split("=>")[0] == m.neu.split("=>")[0] for m in f), "Muster der Fallunterscheidung bleiben")
pruefe(not any(m.dekl == "t" for m in ms), "Sätze bleiben unverändert")

# Musterfälle (Rückmeldung StGB Paket 2): Vorgabe `muster*`/`beispiel*` nicht mutieren, `--def` geht vor
SRCM = SRC.replace("end Probe", "def musterFall : Nat := 7\n\ndef beispielTag : Bool := true\n\nend Probe")
ms = mutiere.mutanten(SRCM, ohne=mutiere.OHNE_STANDARD)
pruefe(not any(m.dekl in ("musterFall", "beispielTag") for m in ms), "Musterfälle ausgenommen")
pruefe(any(m.dekl == "musterFall" for m in mutiere.mutanten(SRCM)), "ohne Ausnahme: Musterfall mutiert")
pruefe(any(m.dekl == "musterFall" for m in mutiere.mutanten(SRCM, nur={"musterFall"}, ohne=mutiere.OHNE_STANDARD)),
       "--def geht vor --ohne")

# Rückmeldung StGB Paket 3/5: qualifizierte Wertung, Methoden und/oder, `|>` kein Vergleich, * und /
SRC5 = """namespace P
def w : Wertung := Wertung.offen
def f (a b : Nat) : Nat := a * b / 100
def k (c : Nat) : Wertung :=
  wertung (c ≥ 3) |>.oder .nein
end P
"""
n5 = {(m.dekl, m.neu.strip()) for m in mutiere.mutanten(SRC5)}
pruefe(("w", "def w : Wertung := Wertung.ja") in n5, "Wertung.offen → Wertung.ja")
pruefe(("f", "def f (a b : Nat) : Nat := a / b / 100") in n5, "* → /")
pruefe(("k", "wertung (c ≥ 3) |>.und .nein") in n5, ".oder → .und")
pruefe(not any("|≥" in x for _, x in n5), f"`|>` ist kein Vergleich: {n5}")

print("OK: mutiere" if fehler == 0 else f"{fehler} Fehler")
sys.exit(1 if fehler else 0)
