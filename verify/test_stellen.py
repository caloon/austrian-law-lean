#!/usr/bin/env python3
"""Tests für `tools/saetze.py` (Zerlegung in Stellen) und `tools/stellen.py` (Abdeckung je Stelle).

Offline: Die Texte von ABGB §§ 460a, 466a, 466b, 466c liegen als RIS-Ausschnitt (CC BY 4.0) unter
`verify/fixtures/stellen/`. Die Probe `Probe21.lean` ordnet jede Stelle zu; die Tests lassen Tags weg und prüfen, dass
die Lücken gemeldet werden, die das Review von Paket 21 gefunden hat. Aufruf: `python3 verify/test_stellen.py`.
"""

from __future__ import annotations

import re
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import saetze  # noqa: E402
import stellen  # noqa: E402

FIX = ROOT / "verify" / "fixtures" / "stellen"
saetze.cache_verzeichnisse = lambda: [FIX]  # nur die Fixtures, nie das Netz
PROBE = (FIX / "Probe21.lean").read_text(encoding="utf-8")

fehler = 0


def pruefe(bedingung: bool, was: str) -> None:
    global fehler
    if not bedingung:
        fehler += 1
        print("FEHLER:", was)


def lauf(text: str, streng: bool = False) -> stellen.Ergebnis:
    with tempfile.TemporaryDirectory() as d:
        p = Path(d) / "Probe.lean"
        p.write_text(text, encoding="utf-8")
        stellen._TEXTE.clear()
        alt = stellen.lean_dateien
        stellen.lean_dateien = lambda: []  # nur die Probe
        try:
            return stellen.pruefen([p], streng=streng)
        finally:
            stellen.lean_dateien = alt


# 1. Satzgrenzen: Abkürzungen, Ordnungszahlen, Verweise
s = saetze.saetze("Das gilt nach § 5 Abs. 2 Z 1 bzw. lit. a nicht. Die Frist endet am 1. Jänner. Siehe § 462. Er zahlt.")
pruefe(len(s) == 4, f"Satzgrenzen: {s}")
s = saetze.saetze("Diesem ist die Einlösung der Forderung zu gestatten (§ 462). Der Verkauf ist z. B. öffentlich.")
pruefe(len(s) == 2, f"Klammer und z. B.: {s}")
s = saetze.saetze("Er wird im 2. Rang eingetragen. Das BGBl. I Nr. 120/2005. Ende.")
pruefe(len(s) == 3, f"Ordnungszahl und BGBl: {s}")

# 2. Zerlegung der Fixtures: Absätze, Sätze, Schlüssel im Schema von offenesrecht.at (+ /satz<M>)
st, _ = saetze.paragraph_stellen(nor="NOR40070099")
schl = [x.schluessel for x in st]
pruefe(schl[:5] == [f"10001622/p466b/abs1/satz{i}" for i in range(1, 6)], f"§ 466b Abs 1: {schl[:5]}")
pruefe("10001622/p466b/abs2" in schl and "10001622/p466b/abs4/satz2" in schl, f"§ 466b Abs 2/4: {schl}")
pruefe(len(st) == 10, f"§ 466b hat 10 Stellen, gefunden {len(st)}")
pruefe(st[5].bezeichnung == "§ 466b Abs 2", st[5].bezeichnung)
pruefe("10001622/p466b/abs2/satz1" in st[5].aliase, "Alias satz1 für einsätzigen Absatz")

# 3. Volle Probe: alles zugeordnet
e = lauf(PROBE)
pruefe(not e.fehler and not e.warnungen, f"volle Probe: {e.fehler + e.warnungen}")
pruefe(e.absaetze == 14 and e.saetze_n == 26, f"Kennzahlen {e.absaetze}/{e.saetze_n}")


def ohne(*zeilen_muster: str) -> str:
    t = PROBE
    for m in zeilen_muster:
        t = re.sub(r"^.*" + re.escape(m) + r".*\n", "", t, flags=re.M)
    return t


# 4. Bekannte Lücken aus Paket 21 (Review): Weglassen muss gemeldet werden
e = lauf(ohne("p466b/abs1/satz1:", "p466b/abs1/satz2:"))
w = "\n".join(e.warnungen)
pruefe("§ 466b Abs 1 Satz 1" in w and "§ 466b Abs 1 Satz 2" in w, f"§ 466b Abs 1 Satz 1/2 nicht gemeldet: {w}")
pruefe(not e.fehler, f"Satzlücke ist nur Warnung: {e.fehler}")
e = lauf(ohne("p466b/abs1/satz1:", "p466b/abs1/satz2:"), streng=True)
pruefe(len(e.fehler) == 2, f"--streng: Satzlücken sind Fehler: {e.fehler}")

t = ohne("p466b/abs4/satz1:").replace("@key p466b/abs2, p466b/abs4/satz1, p466b/abs4/satz2", "@key p466b/abs2")
e = lauf(t)
pruefe(any("§ 466b Abs 4" in f for f in e.fehler), f"§ 466b Abs 4 (ganzer Absatz) muss Fehler sein: {e.fehler}")

e = lauf(ohne("p466c/abs1/satz1:"))
pruefe(any("§ 466c Abs 1 Satz 1" in w for w in e.warnungen), f"§ 466c Abs 1 Satz 1: {e.warnungen}")

# 5. Formfehler: Schlüssel, den es nicht gibt; Begründung fehlt; ganzer Paragraph aus der Fassung-Zeile vergessen
e = lauf(PROBE.replace("@key p466c/abs5", "@key p466c/abs6"))
pruefe(any("p466c/abs6 gibt es im Text nicht" in f for f in e.fehler), f"falscher Schlüssel: {e.fehler}")
e = lauf(PROBE.replace("p466a/abs2: Bedachtnahme auf die Interessen des Pfandgebers (Wertung ohne Rechtsfolge)", "p466a/abs2:"))
pruefe(any("ohne Begründung" in f for f in e.fehler), f"fehlende Begründung: {e.fehler}")
t = re.sub(r".*p460a.*\n", "", PROBE)
e = lauf(t)
pruefe(any("§ 460a Abs 1" in f for f in e.fehler) and any("§ 460a Abs 2" in f for f in e.fehler),
       f"§ 460a nur in der Fassung-Zeile: {e.fehler}")

# 6. Ohne Tags: kein Opt-in, keine Meldung
e = lauf(re.sub(r"@(key|nicht-modelliert)", "", PROBE))
pruefe(e.absaetze == 0 and not e.fehler, "ohne Tags kein Opt-in")

# 7. Bericht (Heuristik) findet nur genannte Stellen
with tempfile.TemporaryDirectory() as d:
    p = Path(d) / "Alt.lean"
    p.write_text("/-!\nFassung: § 466c (`NOR40070100`).\n\n§ 466c Abs 1 Satz 2, Abs 2 bis 5.\n-/\n", encoding="utf-8")
    b = stellen.bericht([p])
    pruefe("§ 466c Abs 1 Satz 1 (" in b and "§ 466c Abs 2 (" not in b, f"Bericht: {b}")

print("OK: stellen" if fehler == 0 else f"{fehler} Fehler")
sys.exit(1 if fehler else 0)
