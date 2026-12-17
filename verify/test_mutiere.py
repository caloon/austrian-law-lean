#!/usr/bin/env python3
"""Tests für `tools/mutiere.py` ohne Lean: Mutationsarten, Bereiche der Deklarationen, Zählkriterium.

Aufruf: `python3 verify/test_mutiere.py`.

Der Teil mit Lean (künstliche Probemodule, `-j 2`, Aufräumen, Zeitlimit) läuft nur, wenn `lake env` Lean findet
(`source ~/scratch/lean/env.sh`); sonst steht „übersprungen“ da. Mit `GATE=1` oder `CI=true` zählt das Fehlen von Lean als Fehler.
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

# Modus „Sätze in einem anderen Modul“ (Gruppen): Importgraph, Module dazwischen, Arbeitsplatz
import os  # noqa: E402
import shutil  # noqa: E402
import threading  # noqa: E402
import time  # noqa: E402
import subprocess  # noqa: E402
import tempfile  # noqa: E402

MODULE = {
    "Probe/A.lean": """namespace PA

def grenze : Nat := 5

def zulaessig (n : Nat) : Bool := n ≤ grenze

def lose (n : Nat) : Bool := n == 7

end PA
""",
    "Probe/Z.lean": """import Probe.A

namespace PZ

def naechste : Nat := PA.grenze + 1

theorem naechste_ist : naechste = 6 := by decide

end PZ
""",
    # ungültiger Mutant (`+` → `-` gibt es für V nicht) und ein Mutant, den schon ein Satz derselben Datei bricht
    "Probe/C.lean": """structure V where
  n : Nat

instance : Add V := ⟨fun a b => ⟨a.n + b.n⟩⟩

def summe (a b : V) : V := a + b

def zwei : Nat := 2

theorem zwei_ist : zwei = 2 := by decide
""",
    "Probe/D.lean": """import Probe.C

theorem d_zwei : zwei + 0 = 2 := by decide
""",
    "Probe/U.lean": """theorem unabhaengig : 1 = 1 := rfl
""",
    "Probe/K.lean": """import Probe.A

theorem kaputt : PA.grenze = 6 := by decide
""",
    "Probe/B.lean": """import Probe.Z

theorem grenze_ok : PA.zulaessig 5 = true := by decide

theorem grenze_aus : PA.zulaessig 6 = false := by decide

theorem frei : PA.zulaessig 0 = true := by decide
""",
}
alt_root = mutiere.ROOT
with tempfile.TemporaryDirectory() as tmp_:
    tmp = Path(tmp_)
    for pfad, text in MODULE.items():
        (tmp / pfad).parent.mkdir(parents=True, exist_ok=True)
        (tmp / pfad).write_text(text, encoding="utf-8")
    mutiere.ROOT = tmp
    try:
        pruefe(mutiere.modulname(tmp / "Probe/B.lean") == "Probe.B", "Modulname aus dem Pfad")
        pruefe(mutiere.importe("Probe.B") == ["Probe.Z"] and mutiere.importe("Probe.Z") == ["Probe.A"], "Importe im Repo")
        pruefe(mutiere.vorfahren("Probe.B") == {"Probe.Z", "Probe.A"}, "mittelbare Importe")
        pruefe(mutiere.zwischen("Probe.A", "Probe.B") == ["Probe.Z"], f"Module dazwischen: {mutiere.zwischen('Probe.A', 'Probe.B')}")
        pruefe(mutiere.zwischen("Probe.Z", "Probe.B") == [] and mutiere.zwischen("Probe.A", "Probe.Z") == [], "keine Module dazwischen")

        # Import-Regex: auch `public import`, `meta import`, `import all`
        for text, erwartet in (("import A.B\nimport C", ["A.B", "C"]), ("public import A.B", ["A.B"]), ("meta import A.B", ["A.B"]),
                               ("import all A.B", ["A.B"]), ("-- import X\nimport  Y.Z", ["Y.Z"])):
            pruefe(mutiere.IMPORT.findall(text) == erwartet, f"Import-Regex {text!r}: {mutiere.IMPORT.findall(text)}")
        # Satzmodul ohne Importweg zum mutierten Modul: Fehler statt lauter Überlebender (ohne Lean prüfbar)
        e_u = mutiere.pruefen_module(tmp / "Probe/A.lean", [tmp / "Probe/U.lean"], tmp / "mut", 1, None, False)
        pruefe("importiert Probe.A nicht" in e_u.get("fehler", ""), f"Satzmodul ohne Importweg: {e_u.get('fehler')}")
        pruefe(not (tmp / "mut").exists(), "bei dem Fehler nichts angelegt")
        # Zwischenmodul unverändert: Warnung mit Zahl der Sätze (ohne Lean: danach Fehler „lean … nicht gefunden“)
        alt_umgebung = mutiere.lean_umgebung
        mutiere.lean_umgebung = lambda: ("", "")
        try:
            e_w = mutiere.pruefen_module(tmp / "Probe/A.lean", [tmp / "Probe/B.lean"], tmp / "mut", 1, None, False)
            pruefe(e_w.get("zwischen_unveraendert") == {"Probe.Z": 1}
                   and any("Probe.Z (1 Sätze)" in w and "--zwischen-neu" in w for w in e_w.get("warnungen", [])),
                   f"Hinweis auf unverändertes Zwischenmodul: {e_w.get('warnungen')}")
            e_w2 = mutiere.pruefen_module(tmp / "Probe/A.lean", [tmp / "Probe/B.lean"], tmp / "mut", 1, None, False, zwischen_neu=True)
            pruefe("warnungen" not in e_w2, f"mit --zwischen-neu kein Hinweis: {e_w2.get('warnungen')}")
        finally:
            mutiere.lean_umgebung = alt_umgebung

        # Kennzahlen (gemeinsam für beide Modi, auch der alte): --def beschränkt die Listen; Zeitlimit und „alles ungültig“
        sd = mutiere.deklarationen(SRC.split("\n"))
        sm_ = mutiere.mutanten(SRC)
        for m_ in sm_:
            m_.status = "ueberlebt"
        b_alle = mutiere._bericht({}, sm_, sd, ["ein_monat"], None, None)
        b_nur = mutiere._bericht({}, sm_, sd, ["ein_monat"], {"art"}, None)
        pruefe(set(b_alle["defs_ohne_killer"]) == {"zulaessig", "art", "standard"}, f"ohne --def alle Definitionen: {b_alle['defs_ohne_killer']}")
        pruefe(b_nur["defs_ohne_killer"] == ["art"] and b_nur["defs_ohne_mutant"] == [], f"mit --def nur die genannte: {b_nur['defs_ohne_killer']}")
        pruefe("warnungen" not in b_alle, "keine Warnung bei gültigen Mutanten")
        for m_ in sm_:
            m_.status, m_.zeit = "ungueltig", True
        b_zeit = mutiere._bericht({}, sm_, sd, ["ein_monat"], None, None)
        pruefe(b_zeit["ungueltig_zeit"] == len(sm_) and any("Alle Mutanten sind ungültig" in w for w in b_zeit["warnungen"])
               and any("Zeitlimit" in w for w in b_zeit["warnungen"]), f"alles ungültig / Zeitlimit: {b_zeit.get('warnungen')}")
        mz = mutiere.Mutant(0, "x", 1, "", "", "")
        mutiere.auswerten(mz, [mutiere.ZEIT_FEHLER], [])
        pruefe(mz.status == "ungueltig" and mz.zeit, f"Zeitüberschreitung: ungültig mit Zeitzählung: {mz.status} {mz.zeit}")
        mutiere.auswerten(mz, [-1], [])
        pruefe(mz.status == "ungueltig" and not mz.zeit, "Abbruch ohne Zeile: ungültig, aber nicht Zeit")

        # Ctrl-C: die noch nicht begonnenen Aufgaben werden verworfen, die Ausnahme geht weiter
        aufrufe: list[int] = []

        def langsam(i: int) -> int:
            aufrufe.append(i)
            if i == 2:
                raise KeyboardInterrupt
            time.sleep(0.05)
            return i
        try:
            mutiere.parallel(langsam, list(range(40)), 1)
            pruefe(False, "KeyboardInterrupt wird weitergereicht")
        except KeyboardInterrupt:
            pruefe(len(aufrufe) < 40, f"Abbruch verwirft den Rest: {len(aufrufe)} von 40 Aufrufen")
        finally:
            mutiere._abbruch.clear()

        mutiere.ROOT = alt_root
        lean, echter_pfad = mutiere.lean_umgebung()   # `lake env` im Repo (Lean laden: `source ~/scratch/lean/env.sh`)
        mutiere.ROOT = tmp
        if not lean:   # ohne Lean im PATH bleibt der Rest aus
            print("übersprungen: Lauf mit Lean (`lake env` geht nicht)")
            if os.environ.get("GATE") or os.environ.get("CI") == "true":
                pruefe(False, "kein Lean im PATH, aber GATE/CI verlangt den Lauf")
        else:
            lib = tmp / "lib"
            std = echter_pfad.split(":")[-1]
            for m_ in ("Probe.A", "Probe.Z", "Probe.C"):
                o = lib / (m_.replace(".", "/") + ".olean")
                o.parent.mkdir(parents=True, exist_ok=True)
                r = subprocess.run([lean, f"--root={tmp}", "-o", str(o), str(mutiere.modul_datei(m_))], cwd=tmp,
                                   env={**os.environ, "LEAN_PATH": f"{lib}:{std}"}, capture_output=True, text=True)
                pruefe(r.returncode == 0, f"Probemodul {m_} übersetzt: {r.stdout}{r.stderr}")
            mutiere.lean_umgebung = lambda: (lean, f"{lib}:{std}")
            mutiere.build_warnung = lambda module: None   # im Probe-Wurzelverzeichnis gibt es kein Lake-Projekt
            a_ = tmp / "Probe/A.lean"
            olean_vorher = {p_: (p_.stat().st_mtime_ns, p_.stat().st_size) for p_ in lib.rglob("*.olean")}
            e = mutiere.pruefen_module(a_, [tmp / "Probe/B.lean"], tmp / "mut", 2, None, False)
            pruefe("fehler" not in e, f"Original übersetzt: {e.get('fehler')}")
            pruefe(e.get("getoetet", 0) >= 3 and e.get("saetze_ohne_bruch") == ["frei"],
                   f"Mutanten im Schema brechen Sätze im anderen Modul: {e.get('getoetet')}, ohne Bruch {e.get('saetze_ohne_bruch')}")
            pruefe(e.get("saetze", {}).get("grenze_ok") and e.get("saetze", {}).get("grenze_aus"), f"grenze_ok/-aus gebrochen: {e.get('saetze')}")
            pruefe(e.get("defs_ohne_killer") == ["lose"], f"Definition ohne Killer: {e.get('defs_ohne_killer')}")
            pruefe(len(e.get("ueberlebt", [])) >= 2 and all(u["def"] == "lose" for u in e["ueberlebt"]), "Überlebende nur in `lose`")
            pruefe(e.get("gueltig", 0) + e.get("ungueltig", 0) == e.get("mutanten"), "Zählung geht auf")
            pruefe((tmp / "Probe/A.lean").read_text(encoding="utf-8") == MODULE["Probe/A.lean"], "Quelle unverändert")
            # ein Mutant, der in der mutierten Datei selbst nicht übersetzt, ist ungültig (z. B. `grenze : Nat := 5` → `none`-Mutant)
            e1 = mutiere.pruefen_module(a_, [tmp / "Probe/B.lean"], tmp / "mut", 1, {"grenze"}, False)
            pruefe(e1.get("getoetet") == 2 and e1.get("defs_ohne_killer") == [], f"grenze ±1: {e1.get('getoetet')} {e1.get('defs_ohne_killer')}")
            # Modul dazwischen: ohne --zwischen-neu bleibt Z unverändert, mit wird Z mit übersetzt und `naechste_ist` zählt mit
            pruefe("naechste_ist" not in e["saetze"], "Zwischenmodul nicht neu: seine Sätze zählen nicht")
            e2 = mutiere.pruefen_module(a_, [tmp / "Probe/B.lean"], tmp / "mut", 1, {"grenze"}, False, zwischen_neu=True)
            pruefe(e2.get("saetze", {}).get("naechste_ist") is True, f"Zwischenmodul neu: Satz {e2.get('saetze')}")
            # Stichprobe
            e3 = mutiere.pruefen_module(a_, [tmp / "Probe/B.lean"], tmp / "mut", 1, None, True, stichprobe=3)
            pruefe(e3.get("mutanten") == 3 and e3.get("mutanten_gesamt", 0) > 3, f"Stichprobe: {e3}")
            # Warnung zum Build erscheint im Bericht
            mutiere.build_warnung = lambda module: "TESTWARNUNG Build"
            e4 = mutiere.pruefen_module(a_, [tmp / "Probe/B.lean"], tmp / "mut", 1, {"lose"}, False)
            pruefe("TESTWARNUNG Build" in e4.get("warnungen", []), f"Build-Warnung im Bericht: {e4.get('warnungen')}")
            mutiere.build_warnung = lambda module: None
            # Original der Satzdatei übersetzt nicht: Fehler, kein Lauf
            ek = mutiere.pruefen_module(a_, [tmp / "Probe/K.lean"], tmp / "mut", 1, None, False)
            pruefe("übersetzt nicht" in ek.get("fehler", "") and "K.lean" in ek.get("fehler", ""), f"Original übersetzt nicht: {ek.get('fehler')}")
            # Zeitlimit: schon das Original reißt es (sehr kleines Limit) → Fehler; lean_lauf selbst meldet ZEIT_FEHLER
            rc_t, fz_t, _ = mutiere.lean_lauf(tmp / "Probe/A.lean", [lean], f"{lib}:{std}", zeit=0.001)
            pruefe(rc_t != 0 and fz_t == [mutiere.ZEIT_FEHLER], f"Zeitlimit: {rc_t} {fz_t}")
            pruefe(not mutiere._aktiv, "nach dem Zeitlimit läuft kein Lean-Aufruf mehr")
            # ungültiger Mutant (summe: + → -), von der Datei selbst getöteter Mutant (zwei ±1: zwei_ist), `-j 2`
            c_ = tmp / "Probe/C.lean"
            ec = mutiere.pruefen_module(c_, [tmp / "Probe/D.lean"], tmp / "mut", 2, None, False)
            pruefe("fehler" not in ec and ec.get("mutanten") == 3 and ec.get("ungueltig") == 1 and ec.get("getoetet") == 2,
                   f"ungültig/getötet: {ec}")
            pruefe(ec.get("saetze") == {"zwei_ist": True, "d_zwei": False}, f"früh getötet: der Satz der Satzdatei läuft nicht: {ec.get('saetze')}")
            pruefe(ec.get("ungueltig_zeit") == 0 and "warnungen" not in ec, f"keine Warnung bei gutem Lauf: {ec.get('warnungen')}")
            # Aufräumen: keine Arbeitsverzeichnisse, die Original-.olean unverändert (Symlinks nie durchschrieben)
            pruefe(not (tmp / "mut" / "Probe.C").exists() or not list((tmp / "mut" / "Probe.C").iterdir()),
                   f"Arbeitsverzeichnisse entfernt: {list((tmp / 'mut').rglob('*'))[:5]}")
            pruefe(not list((tmp / "mut").rglob("w*")), "kein w<k> übrig")
            pruefe(olean_vorher == {p_: (p_.stat().st_mtime_ns, p_.stat().st_size) for p_ in lib.rglob("*.olean")},
                   "Original-.olean unverändert")
            pruefe(not mutiere._aktiv, "kein Lean-Aufruf bleibt zurück")
            # zwei Läufe zugleich mit demselben --mut kollidieren nicht
            ergebnisse: list[dict] = []
            laeufe = [threading.Thread(target=lambda: ergebnisse.append(
                mutiere.pruefen_module(c_, [tmp / "Probe/D.lean"], tmp / "mut", 1, {"zwei"}, False))) for _ in range(2)]
            for t_ in laeufe:
                t_.start()
            for t_ in laeufe:
                t_.join()
            pruefe(len(ergebnisse) == 2 and all("fehler" not in r_ and r_.get("getoetet") == 2 for r_ in ergebnisse),
                   f"zwei Läufe zugleich: {ergebnisse}")
            pruefe(not list((tmp / "mut").rglob("w*")), "nach den zwei Läufen kein w<k> übrig")
    finally:
        mutiere.ROOT = alt_root

print("OK: mutiere" if fehler == 0 else f"{fehler} Fehler")
sys.exit(1 if fehler else 0)
