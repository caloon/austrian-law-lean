#!/usr/bin/env python3
"""Mutationsprüfung: Wie fest binden die Sätze eines Moduls seine Definitionen? Ein Werkzeug mit festen Mutationsarten
und einem Zählkriterium.

Aufruf (aus dem Repo-Wurzelverzeichnis, nach `lake build` der importierten Module):

    python3 tools/mutiere.py AustrianLawLean/ABGB/X.lean [weitere …] --mut /tmp/mut/p25 [-j 2] [--json bericht.json]
    python3 tools/mutiere.py … --nur-zaehlen          # nur die Mutanten zählen, nichts bauen
    python3 tools/mutiere.py … --def verkaufZulaessig  # nur diese Definition(en)
    python3 tools/mutiere.py … --ohne 'fall*'          # Definitionen ausnehmen (Glob); Vorgabe: muster*, beispiel*
    python3 tools/mutiere.py … --alle                  # auch Musterfälle und Beispiele mutieren

**Gruppen (Sätze in einem anderen Modul):** Bei den Gruppen liegen Schema (`Gruppen/X.lean`), Daten (`XDaten.lean`) und Sätze
(`XPruefung.lean`) in getrennten Modulen; ein Mutant im Schema bricht dort keinen Satz derselben Datei. Mit
`--saetze-in MODUL.lean` (mehrfach möglich) entstehen die Mutanten wie bisher in den Dateien der Kommandozeile, geprüft werden
aber die Sätze in den `--saetze-in`-Dateien (und die der mutierten Datei selbst):

    python3 tools/mutiere.py AustrianLawLean/Gruppen/X.lean --saetze-in AustrianLawLean/Gruppen/XPruefung.lean --mut ~/scratch/mut/x
    python3 tools/mutiere.py … X.lean XDaten.lean --daten-stichprobe 40 --saetze-in …   # Daten: nur eine Stichprobe, nur auf Wunsch

**Voraussetzungen:** (1) Das Lean aus `lake env` im PATH (`source ~/scratch/lean/env.sh`). (2) Ein aktueller Build:
vorher `lake build <Satzmodul>` (Module, Zwischenmodule und Satzmodul kommen als `.olean` aus dem Build, nur die mutierte Datei
und die Satzdatei werden aus der Quelle übersetzt); das Werkzeug prüft das mit `lake build --no-build` und warnt, wenn der Build
veraltet ist (`--keine-buildpruefung` schaltet das ab). (3) Jede Satzdatei importiert das mutierte Modul (mittelbar), sonst
bricht das Werkzeug mit Ausgang 2 ab. Höchstens `-j 2` (CPU). Ein Lean-Aufruf darf höchstens `--zeit` Sekunden dauern (Vorgabe
1200): wer es überschreitet, macht den Mutanten ungültig (eigene Zählung „Zeitlimit“). Ctrl-C beendet die laufenden Lean-Aufrufe
und räumt die Arbeitsverzeichnisse (`--mut/<Modul>/lauf-…/`, je Lauf eindeutig) auf. Eine Warnung erscheint auch, wenn mehr
Mutanten ungültig als gültig sind (meist ein Aufbaufehler) und wenn Zwischenmodule unverändert bleiben (siehe unten).

Je Mutant wird nur das mutierte Modul übersetzt (`lean -o`, als `.olean` in einem Arbeitsverzeichnis unter `--mut`, das die
übrigen `.olean` des Baus per Symlink spiegelt) und danach die Satzdatei gegen diese Kopie. Module dazwischen (z. B. das
Datenmodul beim Schema) bleiben unverändert (ihre Sätze zählen dann nicht, und was dort schon ausgewertet steht, etwa
`decide`-Beweise, merkt den Mutanten nicht: ein Überlebender kann daran liegen, dann einmal mit `--zwischen-neu` prüfen); mit
`--zwischen-neu` werden sie je Mutant mit übersetzt (langsam, etwa 25 % mehr). Datenmodule
(Name endet auf `Daten`) werden nur mit `--daten-stichprobe N` mutiert (N zufällige Mutanten, `--seed`). Zählkriterium und
Bericht wie oben; „Sätze ohne brechenden Mutanten“ gilt für alle Sätze der Satzdateien und der mutierten Datei.

**Mutationsarten** (nur in Rümpfen von `def`/`abbrev`, ohne Kommentare und Zeichenketten; je Fundstelle ein Mutant):
`zahl+1`/`zahl-1` (Grenze ±1 bei Zahlen), `vergleich` (`≤`↔`<`, `≥`↔`>`, `==`↔`!=`), `verknuepfung` (`&&`↔`||`,
`und`↔`oder`, `min`↔`max`, `+`↔`-`), `negation` (`!`/`nicht` weg, `!` vor einen Bool-Parameter), `wertung`
(`true`↔`false`, `ja`/`nein`/`offen` reihum), `konstruktor` (`.k` gegen den nächsten Konstruktor desselben
`inductive` der Datei), `option` (`some …`→`none`, `none`→`some true`/`some false`), `zweige` (`then a else b` →
`then b else a`), `argumente` (zwei einfache Argumente eines Aufrufs tauschen: `vor tag stichtag` → `vor stichtag tag`),
`funktion` (Aufruf einer Definition gegen die nächste Definition der Datei mit gleicher Signatur: `vor` ↔ `nach`, eine
Datumskonstante gegen eine andere; `Datum.lt` ↔ `Datum.le`), `datum` (Datumskonstante `⟨2005, 6, 1⟩`, `Datum.mk 2005 6 1`
oder `{ jahr := …, monat := …, tag := … }` einen Kalendertag oder ein Jahr früher oder später; die Zahlen darin bekommen
keine `zahl±1`-Mutanten, die einen Tag 32 oder Monat 13 ergäben), `liste` (erstes oder letztes Element einer
Listenkonstante weglassen). Definitionen durch Fallunterscheidung ohne `:=`
(`def f : A → B` und Zeilen `| .x => …`) werden ab dem ersten `|` mutiert, das Muster vor `=>` nie.

**Zählkriterium (eines):** Jeder Mutant wird als Kopie unter `--mut` mit `tools/begrenzt.sh lake env lean -M 2048`
übersetzt. *Ungültig* ist ein Mutant, der schon in einer Definition (`def`, `abbrev`, `structure`, `inductive`,
`instance`) einen Fehler hat (Typfehler, kein Beweis-Signal); er zählt nicht. *Gebrochen* ist ein Satz (`theorem`,
`lemma`, `example`), in dessen Bereich ein Fehler steht. *Getötet* ist ein gültiger Mutant, der mindestens einen Satz
bricht; sonst *überlebt* er. Gemeldet werden je Satz, ob ihn ein Mutant bricht, je Definition, ob sie einen gültigen
Mutanten und einen Killer hat, und alle Überlebenden mit Zeile. Kennzahlen: „Definitionen ohne Killer“ und „Sätze
ohne brechenden Mutanten“ (nicht „Anzahl Mutanten“). Überlebende sind einzeln zu begründen (äquivalent, z. B.
`Nat`-Subtraktion) oder mit einem Satz zu binden.

Die Mutationsprüfung misst nur die Bindung Satz ↔ Definition, nicht ob die Definition das Gesetz trifft; ein
fehlender Satz im Gesetz erzeugt keinen Mutanten (dafür `tools/stellen.py`).
"""

from __future__ import annotations

import argparse
import fnmatch
import json
import os
import queue
import random
import re
import shutil
import signal
import subprocess
import sys
import tempfile
import threading
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass, field
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BEGRENZT = str(Path(__file__).resolve().parent / "begrenzt.sh")
ZEIT = 1200   # Sekunden je Lean-Aufruf (Vorgabe von --zeit); danach gilt der Mutant als ungültig (Zeit)
ZEIT_FEHLER = -2   # „Zeilennummer“ eines Aufrufs, der das Zeitlimit überschritten hat

_aktiv: set[subprocess.Popen] = set()   # laufende Lean-Aufrufe (für den Abbruch mit Ctrl-C)
_sperre = threading.Lock()
_abbruch = threading.Event()

KOPF = re.compile(r"^(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|partial)\s+)*"
                  r"(theorem|lemma|example|def|abbrev|structure|inductive|instance|class|opaque)\b\s*([^\s(:{\[]*)")
GRENZE = re.compile(r"^(namespace|end|open|section|/-|/--|#|set_option|variable|import|universe|attribute|deriving)\b")


@dataclass
class Dekl:
    art: str
    name: str
    start: int   # 1-basiert, einschließlich
    ende: int    # 1-basiert, einschließlich


@dataclass
class Mutant:
    nr: int
    art: str
    zeile: int
    dekl: str
    alt: str
    neu: str
    status: str = ""
    gebrochen: list[str] = field(default_factory=list)
    zeit: bool = False   # ungültig, weil ein Lean-Aufruf das Zeitlimit überschritten hat


def deklarationen(zeilen: list[str]) -> list[Dekl]:
    """Bereiche der Deklarationen; ein Docstring `/-- … -/` gehört zur folgenden Deklaration (Lean meldet manche
    Fehler am Anfang des Docstrings)."""
    aus: list[Dekl] = []
    akt: Dekl | None = None
    im_kommentar = False
    doc_start: int | None = None

    def schliessen(bis: int) -> None:
        nonlocal akt
        if akt:
            akt.ende = bis
            aus.append(akt)
            akt = None
    for i, z in enumerate(zeilen, 1):
        s = z.strip()
        if im_kommentar:
            if "-/" in z:
                im_kommentar = False
            continue
        if s.startswith("/-"):
            schliessen(i - 1)
            doc_start = i if s.startswith("/--") else None
            if "-/" not in s[2:]:
                im_kommentar = True
            continue
        m = KOPF.match(z)
        if m:
            schliessen(i - 1)
            akt = Dekl(m.group(1), m.group(2) or f"{m.group(1)}@{i}", doc_start or i, i)
            doc_start = None
        elif GRENZE.match(z):
            schliessen(i - 1)
            doc_start = None
    schliessen(len(zeilen))
    return aus


def _code_teil(z: str) -> tuple[str, str]:
    """(Code, Rest ab Zeilenkommentar); Zeichenketten bleiben im Code, werden aber nicht mutiert."""
    i = z.find("--")
    return (z, "") if i < 0 else (z[:i], z[i:])


def _inductives(src: str) -> dict[str, list[str]]:
    """Konstruktor -> Konstruktoren seines inductive (aus der Datei) mit gleicher Zahl von Argumenten."""
    aus: dict[str, list[str]] = {}
    for m in re.finditer(r"^inductive\s+\S+[^\n]*\n((?:[ \t]*(?:\||/--|--|deriving)[^\n]*\n|[ \t]+[^\n]*\n)*)", src, re.M):
        ks = []
        for k, rest in re.findall(r"^\s*\|\s*([a-zA-Z_][\w']*)([^\n]*)", m.group(1), re.M):
            stelle = sum(len(g.split()) for g in re.findall(r"[({]([^(){}:]+):", rest))
            ks.append((k, stelle))
        for k, n in ks:
            gleich = [x for x, y in ks if y == n]
            if len(gleich) >= 2:
                aus.setdefault(k, gleich)
    return aus


def _balanciert(s: str) -> bool:
    t = 0
    for c in s:
        t += (c == "(") - (c == ")")
        if t < 0:
            return False
    return t == 0


def _params(kopfzeilen: str) -> list[str]:
    ps = []
    for grp, typ in re.findall(r"\(([^():]+):\s*([^()]+?)\)", kopfzeilen):
        if typ.strip() == "Bool":
            ps += [p for p in grp.split() if not p.startswith("_")]
    return ps


WERTUNG = {"ja": "nein", "nein": "offen", "offen": "ja"}
SCHLUESSELWORT = {"if", "then", "else", "match", "with", "fun", "let", "do", "return", "some", "none", "not", "by", "at",
                  "in", "and", "or", "nicht", "und", "oder", "min", "max", "true", "false", "decide", "show", "from",
                  "have", "λ", "where", "for", "mut", "pure", "Nat.min", "Nat.max", "Option.some"}
ATOM = r"(?:[A-Za-z_][\w.']*|\d+|\([^()]*\)|⟨[^⟨⟩]*⟩)"
ARG_PAAR = re.compile(r"(?<![\w.'])(?P<f>[A-Za-z_][\w.']*)\s+(?P<a>" + ATOM + r")\s+(?P<b>" + ATOM + r")"
                      r"(?=\s*(?:$|\)|\]|,|then\b|else\b|with\b|&&|\|\||∧|∨|=>|==|!=|=|<|>|≤|≥|\+|-))")
DATUM = re.compile(r"⟨\s*(?P<j>\d{4})\s*,\s*(?P<m>\d{1,2})\s*,\s*(?P<t>\d{1,2})\s*⟩"
                   r"|Datum\.mk\s+(?P<j2>\d{4})\s+(?P<m2>\d{1,2})\s+(?P<t2>\d{1,2})(?![\w.'])"
                   r"|\{\s*jahr\s*:=\s*(?P<j3>\d{4})\s*,\s*monat\s*:=\s*(?P<m3>\d{1,2})\s*,\s*tag\s*:=\s*(?P<t3>\d{1,2})\s*\}")


def _datum_verschoben(j: int, m: int, t: int, tage: int = 0, jahre: int = 0) -> tuple[int, int, int]:
    import datetime
    if jahre:
        j += jahre
        if m == 2 and t == 29 and not (j % 4 == 0 and (j % 100 != 0 or j % 400 == 0)):
            t = 28
        return j, m, t
    d = datetime.date(j, m, t) + datetime.timedelta(days=tage)
    return d.year, d.month, d.day


def _datum_text(m: re.Match, j: int, mo: int, t: int) -> str:
    if m.group("j"):
        return f"⟨{j}, {mo}, {t}⟩"
    if m.group("j2"):
        return f"Datum.mk {j} {mo} {t}"
    return f"{{ jahr := {j}, monat := {mo}, tag := {t} }}"


def _signatur(kopf: str, name: str) -> str | None:
    """Signatur einer Definition ohne Parameternamen: „(a b : Datum) : Bool“ → „Datum→Datum→Bool“; None bei impliziten
    oder Instanz-Parametern (dort ist ein Tausch selten typgleich)."""
    i = kopf.find(name)
    if i < 0:
        return None
    rest = kopf[i + len(name):]
    rest = rest.split(":=", 1)[0]
    rest = re.split(r"\n\s*\|", rest, maxsplit=1)[0]
    if "{" in rest or "[" in rest:
        return None
    typen: list[str] = []
    for grp, typ in re.findall(r"\(([^():]+):\s*([^()]+?)\)", rest):
        typen += [re.sub(r"\s+", " ", typ.strip())] * len(grp.split())
    erg = re.sub(r"\([^()]*\)", "", rest)
    if ":" not in erg:
        return None
    return "→".join(typen + [re.sub(r"\s+", " ", erg.split(":", 1)[1].strip())])
TAUSCH = [("&&", "||", "verknuepfung"), ("||", "&&", "verknuepfung"), ("≤", "<", "vergleich"), ("<", "≤", "vergleich"),
          ("≥", ">", "vergleich"), (">", "≥", "vergleich"), ("==", "!=", "vergleich"), ("!=", "==", "vergleich")]


OHNE_STANDARD = ["muster*", "beispiel*"]   # Musterfälle und Beispieldaten: Eingaben der Sätze, keine Regel


def ausgenommen(name: str, ohne: list[str] | None) -> bool:
    kurz = name.split(".")[-1]
    return any(fnmatch.fnmatchcase(kurz, g) or fnmatch.fnmatchcase(name, g) for g in (ohne or []))


def mutanten(src: str, nur: set[str] | None = None, ohne: list[str] | None = None) -> list[Mutant]:
    zeilen = src.split("\n")
    dekl = deklarationen(zeilen)
    ind = _inductives(src)
    aus: list[Mutant] = []

    def neu(art: str, i: int, d: Dekl, code: str, rest: str, a: int, b: int, ersatz: str) -> None:
        z = code[:a] + ersatz + code[b:] + rest
        if z != zeilen[i - 1]:
            aus.append(Mutant(len(aus), art, i, d.name, zeilen[i - 1], z))

    # Definitionen gleicher Signatur (für `funktion`): Name -> nächster Name derselben Signatur (reihum)
    sig: dict[str, list[str]] = {}
    for d in dekl:
        if d.art in ("def", "abbrev"):
            kurz = d.name.split(".")[-1]
            s = _signatur("\n".join(zeilen[d.start - 1:d.ende]), d.name)
            if s:
                sig.setdefault(s, []).append(kurz)
    tausch_fn: dict[str, str] = {}
    for namen in sig.values():
        if len(namen) >= 2:
            for k, n in enumerate(namen):
                tausch_fn[n] = namen[(k + 1) % len(namen)]

    for d in dekl:
        if d.art not in ("def", "abbrev") or (nur and d.name.split(".")[-1] not in nur and d.name not in nur):
            continue
        if not nur and ausgenommen(d.name, ohne):
            continue
        kopf_txt = "\n".join(zeilen[d.start - 1:d.ende])
        ps = _params(kopf_txt.split(":=", 1)[0])
        rumpf_ab = False
        kopf_gesehen = False
        for i in range(d.start, d.ende + 1):
            z = zeilen[i - 1]
            if z.strip().startswith(("/--", "--", "deriving")):
                continue
            code, rest = _code_teil(z)
            start = 0
            if KOPF.match(z):
                kopf_gesehen = True
            if not rumpf_ab:
                if ":=" in code:
                    start = code.index(":=") + 2
                elif kopf_gesehen and not KOPF.match(z) and code.lstrip().startswith("|"):
                    start = 0   # Definition durch Fallunterscheidung: der Rumpf beginnt mit dem ersten Zweig
                else:
                    continue
                rumpf_ab = True
            # Zeichenketten ausblenden
            maske = re.sub(r'"[^"]*"', lambda m: " " * len(m.group(0)), code)
            body = maske[start:]
            muster = body.split("=>", 1)[0] if body.lstrip().startswith("|") else ""  # Muster eines match-Zweigs

            def treffer(pat: str):
                for m in re.finditer(pat, body):
                    yield start + m.start(), start + m.end(), m
            daten = []
            for a, b, m in treffer(DATUM.pattern):
                if a - start < len(muster):
                    continue
                j, mo, tg = (int(m.group(k) or m.group(k + "2") or m.group(k + "3")) for k in ("j", "m", "t"))
                daten.append((a, b))
                try:
                    for art_, verschoben in (("datum-1", _datum_verschoben(j, mo, tg, tage=-1)),
                                             ("datum+1", _datum_verschoben(j, mo, tg, tage=1)),
                                             ("datum-1", _datum_verschoben(j, mo, tg, jahre=-1)),
                                             ("datum+1", _datum_verschoben(j, mo, tg, jahre=1))):
                        neu(art_, i, d, code, rest, a, b, _datum_text(m, *verschoben))
                except ValueError:
                    pass   # kein gültiges Datum (dann ist es keine Datumskonstante)
            for a, b, m in treffer(r"(?<![\w.'])(\d+)(?![\w.'])"):
                if a - start < len(muster) or any(x <= a < y for x, y in daten):
                    continue   # Zahl im Muster eines Zweigs oder in einer Datumskonstante
                n = int(m.group(1))
                neu("zahl+1", i, d, code, rest, a, b, str(n + 1))
                if n > 0:
                    neu("zahl-1", i, d, code, rest, a, b, str(n - 1))
            for alt_op, neu_op, art in TAUSCH:
                pat = re.escape(alt_op)
                if alt_op in ("<", ">"):
                    pat = r"(?<![<>=|-])" + pat + r"(?![=>|-])"   # nicht in `|>`, `<|`, `->`, `<-`
                for a, b, _ in treffer(pat):
                    neu(art, i, d, code, rest, a, b, neu_op)
            for w1, w2 in (("und", "oder"), ("oder", "und"), ("min", "max"), ("max", "min")):
                # auch als Feld/Methode: `Wertung.und x y`, `a |>.oder b`
                for a, b, _ in treffer(rf"(?<![\w'])(?<![\w']\.[\w']){w1}(?![\w'])"):
                    neu("verknuepfung", i, d, code, rest, a, b, w2)
            for a, b, m in treffer(r"(?<=\s)[*/](?=\s)"):
                if a - start >= len(muster):
                    neu("verknuepfung", i, d, code, rest, a, b, "/" if m.group(0) == "*" else "*")
            for a, b, _ in treffer(r"(?<=\s)[+-](?=\s)"):
                if a - start < len(muster):
                    continue   # `n + 1` im Muster: ergäbe nur ein ungültiges Muster
                neu("verknuepfung", i, d, code, rest, a, b, "-" if code[a] == "+" else "+")
            for a, b, _ in treffer(r"(?<![\w.'!=])!(?=[\w(])"):
                neu("negation", i, d, code, rest, a, b, "")
            for a, b, _ in treffer(r"(?<![\w.'])nicht\s+(?=[\w(])"):
                neu("negation", i, d, code, rest, a, b, "")
            for p in ps:
                for a, b, _ in treffer(rf"(?<![\w.'!]){re.escape(p)}(?![\w'])"):
                    neu("negation", i, d, code, rest, a, b, f"(!{p})")
            for a, b, m in treffer(r"(?<![\w'])(true|false)(?![\w'])"):
                if a - start < len(muster):
                    continue
                neu("wertung", i, d, code, rest, a, b, "false" if m.group(1) == "true" else "true")
            for a, b, m in treffer(r"(?<![\w'])(\.?)(ja|nein|offen)(?![\w'])"):
                qualifiziert = code[max(0, a - 8):a] == "Wertung."
                if (code[max(0, a - 1)] == "." and not m.group(1) and not qualifiziert) or a - start < len(muster):
                    continue
                neu("wertung", i, d, code, rest, a, b, m.group(1) + WERTUNG[m.group(2)])
            for a, b, m in treffer(r"(?<![\w'])\.([a-zA-Z_][\w']*)"):
                if a - start < len(muster):
                    continue  # Konstruktor im Muster: ergäbe nur doppelte oder fehlende Fälle
                k = m.group(1)
                if k in ind and k not in WERTUNG:
                    ks = ind[k]
                    neu("konstruktor", i, d, code, rest, a, b, "." + ks[(ks.index(k) + 1) % len(ks)])
            for a, b, m in treffer(r"(?<![\w'])some\s+(\([^()]*\)|[\w.']+)"):
                if a - start < len(muster):
                    continue
                neu("option", i, d, code, rest, a, b, "none")
            for a, b, _ in treffer(r"(?<![\w'])none(?![\w'])"):
                if a - start < len(muster):
                    continue
                neu("option", i, d, code, rest, a, b, "some true")
                neu("option", i, d, code, rest, a, b, "some false")
            for a, b, m in treffer(ARG_PAAR.pattern):
                if a - start < len(muster):
                    continue
                f, x, y = m.group("f"), m.group("a"), m.group("b")
                if f in SCHLUESSELWORT or x in SCHLUESSELWORT or y in SCHLUESSELWORT or x == y or f.split(".")[-1] in ("min", "max"):
                    continue
                if f in ps or re.fullmatch(r"\d+", f):
                    continue
                neu("argumente", i, d, code, rest, start + m.start("a"), start + m.end("b"), f"{y}{code[start + m.end('a'):start + m.start('b')]}{x}")
            for kurz, anderer in tausch_fn.items():
                if kurz == d.name.split(".")[-1]:
                    continue
                for a, b, _ in treffer(rf"(?<![\w.']){re.escape(kurz)}(?![\w'])"):
                    if a - start < len(muster):
                        continue
                    neu("funktion", i, d, code, rest, a, b, anderer)
            for a, b, m in treffer(r"\[([^\[\]]+)\]"):
                if a - start < len(muster):
                    continue
                innen = code[a + 1:b - 1]
                teile, tiefe, s0 = [], 0, 0
                for k, c in enumerate(maske[a + 1:b - 1]):
                    tiefe += (c in "(⟨{") - (c in ")⟩}")
                    if c == "," and tiefe == 0:
                        teile.append(innen[s0:k])
                        s0 = k + 1
                teile.append(innen[s0:])
                if len(teile) >= 2:   # Listenkonstante: erstes oder letztes Element weglassen
                    neu("liste", i, d, code, rest, a, b, "[" + ",".join(teile[1:]).strip() + "]")
                    neu("liste", i, d, code, rest, a, b, "[" + ",".join(teile[:-1]).strip() + "]")
            for a, b, m in treffer(r"(?:(?<=Datum\.)|(?<=\)\.))(lt|le)(?![\w'])"):
                neu("funktion", i, d, code, rest, a, b, "le" if m.group(1) == "lt" else "lt")
            mm = re.search(r"\bthen\s+(.+?)\s+else\s+(.+?)\s*$", body)
            if mm and "then" not in mm.group(1) and " else " not in mm.group(2) and "if" not in mm.group(2) \
                    and _balanciert(mm.group(1)) and _balanciert(mm.group(2)):
                a, b = start + mm.start(), start + mm.end()
                neu("zweige", i, d, code, rest, a, b, f"then {mm.group(2)} else {mm.group(1)}")
    # Doppelte (gleiche neue Zeile) entfernen
    gesehen: set[tuple[int, str]] = set()
    eindeutig = []
    for m in aus:
        if (m.zeile, m.neu) not in gesehen:
            gesehen.add((m.zeile, m.neu))
            m.nr = len(eindeutig)
            eindeutig.append(m)
    return eindeutig


def _abbrechen() -> None:
    """Beendet alle laufenden Lean-Aufrufe samt Kindprozessen und verhindert neue (Ctrl-C, Zeitlimit des Laufs)."""
    _abbruch.set()
    with _sperre:
        laufende = list(_aktiv)
    for p in laufende:
        try:
            os.killpg(p.pid, signal.SIGKILL)
        except OSError:
            pass


def lean_lauf(datei: Path, lean: list[str] | None = None, lean_path: str | None = None,
              root: Path | None = None, olean: Path | None = None, zeit: float | None = None) -> tuple[int, list[int], str]:
    """Übersetzt eine Datei. Vorgabe: `lake env lean`. Mit `lean` (Befehl) und `lean_path` wird `lean` unmittelbar
    aufgerufen; `root` und `olean` erzeugen dabei eine `.olean` mit dem Modulnamen relativ zu `root`.
    Nach `zeit` Sekunden (Vorgabe `ZEIT`) wird der Aufruf samt Kindprozessen beendet; das Ergebnis ist dann
    `(-1, [ZEIT_FEHLER], …)`, ein Abbruch ohne Fehlerzeile `(rc, [-1], …)`."""
    if lean is None:
        befehl = [BEGRENZT, "lake", "env", "lean", "-M", "2048", str(datei)]
        umgebung = {**os.environ}
    else:
        befehl = [BEGRENZT, *lean, "-M", "2048"]
        if root is not None and olean is not None:
            befehl += [f"--root={root}", "-o", str(olean)]
        befehl.append(str(datei))
        umgebung = {**os.environ, "LEAN_PATH": lean_path or ""}
    if _abbruch.is_set():
        return -1, [-1], "abgebrochen"
    p = subprocess.Popen(befehl, cwd=ROOT, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, env=umgebung,
                         start_new_session=True)   # eigene Prozessgruppe: Zeitlimit und Ctrl-C treffen auch Lean selbst
    with _sperre:
        _aktiv.add(p)
    try:
        try:
            out, err = p.communicate(timeout=ZEIT if zeit is None else zeit)
        except subprocess.TimeoutExpired:
            try:
                os.killpg(p.pid, signal.SIGKILL)
            except OSError:
                pass
            p.communicate()
            return -1, [ZEIT_FEHLER], f"Zeitlimit überschritten: {datei}"
        except BaseException:   # Ctrl-C im Hauptthread: Lean nicht als Waise zurücklassen
            try:
                os.killpg(p.pid, signal.SIGKILL)
            except OSError:
                pass
            p.wait()
            raise
    finally:
        with _sperre:
            _aktiv.discard(p)
    aus = out + err
    name = re.escape(str(datei))
    zeilen = [int(x) for x in re.findall(name + r":(\d+):\d+: error", aus)]
    if p.returncode != 0 and not zeilen:
        zeilen = [-1]  # Abbruch ohne Zeile (Speicher, Zeit): als Fehler außerhalb jedes Satzes
    return p.returncode, zeilen, aus


def parallel(f, items: list, jobs: int) -> list:
    """`list(map(f, items))` mit `jobs` Threads. Bei Ctrl-C (oder einer Ausnahme in `f`) werden die noch nicht begonnenen
    Aufgaben verworfen und die laufenden Lean-Aufrufe beendet; die Ausnahme wird dann weitergereicht."""
    ex = ThreadPoolExecutor(max_workers=jobs)
    try:
        return list(ex.map(f, items))
    except BaseException:
        _abbrechen()
        ex.shutdown(wait=True, cancel_futures=True)
        raise
    finally:
        ex.shutdown(wait=True)


def auswerten(m: Mutant, fehlerzeilen: list[int], dekl: list[Dekl]) -> None:
    if not fehlerzeilen:
        m.status = "ueberlebt"
        return
    m.zeit = ZEIT_FEHLER in fehlerzeilen
    saetze, in_def = set(), False
    for z in fehlerzeilen:
        d = next((x for x in dekl if x.start <= z <= x.ende), None)
        if d is None:
            in_def = True
        elif d.art in ("theorem", "lemma", "example"):
            saetze.add(d.name)
        else:
            in_def = True
    if in_def:
        m.status = "ungueltig"
    else:
        m.status = "getoetet"
        m.gebrochen = sorted(saetze)


def _bericht(ergebnis: dict, ms: list[Mutant], dekl: list[Dekl], saetze: list[str], nur: set[str] | None,
             ohne: list[str] | None) -> dict:
    """Zählt aus den ausgewerteten Mutanten die Kennzahlen (gemeinsam für beide Modi). Mit `nur` (`--def`) stehen nur die
    genannten Definitionen in `defs_ohne_killer`/`defs_ohne_mutant` (früher alle der Datei, mit Rauschen)."""
    gebrochen = {s for m in ms for s in m.gebrochen}
    defs = [d.name for d in dekl if d.art in ("def", "abbrev") and (not nur or d.name in nur or d.name.split(".")[-1] in nur)
            and (nur or not ausgenommen(d.name, ohne))]
    ergebnis["ausgenommen"] = [d.name for d in dekl if d.art in ("def", "abbrev") and not nur and ausgenommen(d.name, ohne)]
    gueltig_je_def = {d: [m for m in ms if m.dekl == d and m.status != "ungueltig"] for d in defs}
    ergebnis.update({
        "gueltig": sum(m.status != "ungueltig" for m in ms),
        "getoetet": sum(m.status == "getoetet" for m in ms),
        "ueberlebt": [{"zeile": m.zeile, "def": m.dekl, "art": m.art, "alt": m.alt.strip(), "neu": m.neu.strip()}
                      for m in ms if m.status == "ueberlebt"],
        "ungueltig": sum(m.status == "ungueltig" for m in ms),
        "ungueltig_zeit": sum(m.status == "ungueltig" and m.zeit for m in ms),
        "saetze": {s: s in gebrochen for s in saetze},
        "saetze_ohne_bruch": [s for s in saetze if s not in gebrochen],
        "defs_ohne_killer": [d for d, l in gueltig_je_def.items() if l and not any(m.status == "getoetet" for m in l)],
        "defs_ohne_mutant": [d for d, l in gueltig_je_def.items() if not l],
    })
    if ms and ergebnis["gueltig"] == 0:
        ergebnis.setdefault("warnungen", []).append(
            "Alle Mutanten sind ungültig: das deutet auf einen Fehler im Aufbau (fehlende .olean, falscher Importpfad, "
            "veralteter Build) hin, nicht auf die Sätze.")
    elif ergebnis["ungueltig"] > ergebnis["gueltig"]:
        ergebnis.setdefault("warnungen", []).append(
            f"Mehr ungültige ({ergebnis['ungueltig']}) als gültige Mutanten ({ergebnis['gueltig']}): Aufbau prüfen "
            "(Importpfad, Build, Zeitlimit).")
    if ergebnis["ungueltig_zeit"]:
        ergebnis.setdefault("warnungen", []).append(
            f"{ergebnis['ungueltig_zeit']} Mutant(en) überschritten das Zeitlimit ({ZEIT} s, --zeit) und zählen als ungültig.")
    return ergebnis


def pruefen(datei: Path, mut: Path, jobs: int, nur: set[str] | None, nur_zaehlen: bool,
            ohne: list[str] | None = None) -> dict:
    src = datei.read_text(encoding="utf-8")
    zeilen = src.split("\n")
    dekl = deklarationen(zeilen)
    ms = mutanten(src, nur, ohne)
    modul = datei.stem
    ergebnis: dict = {"datei": datei.as_posix(), "mutanten": len(ms)}
    if nur_zaehlen:
        ergebnis["arten"] = {a: sum(m.art == a for m in ms) for a in sorted({m.art for m in ms})}
        return ergebnis
    ziel = mut / modul
    ziel.mkdir(parents=True, exist_ok=True)
    original = ziel / "original.lean"
    original.write_text(src, encoding="utf-8")
    rc, fz, aus = lean_lauf(original)
    if rc != 0:
        ergebnis["fehler"] = f"Original übersetzt nicht: {aus[:500]}"
        return ergebnis

    def lauf(m: Mutant) -> Mutant:
        p = ziel / f"m{m.nr:04d}.lean"
        z = zeilen[:]
        z[m.zeile - 1] = m.neu
        p.write_text("\n".join(z), encoding="utf-8")
        _, fehler, _ = lean_lauf(p)
        auswerten(m, fehler, dekl)
        return m

    ms = parallel(lauf, ms, jobs)
    saetze = [d.name for d in dekl if d.art in ("theorem", "lemma")]
    return _bericht(ergebnis, ms, dekl, saetze, nur, ohne)


# ---------------------------------------------------------------------------------------------------------------
# Modus „Sätze in einem anderen Modul“ (Gruppen: Schema, Daten, Prüfung)


def lean_umgebung() -> tuple[str, str]:
    """(Pfad der `lean`-Datei, LEAN_PATH von `lake env`); leer, wo nicht gefunden."""
    def lake(*args: str) -> str:
        try:
            return subprocess.run(["lake", "env", *args], cwd=ROOT, capture_output=True, text=True).stdout.strip()
        except OSError:   # kein `lake` im PATH
            return ""
    return lake("sh", "-c", "command -v lean") or shutil.which("lean") or "", lake("printenv", "LEAN_PATH")


def modulname(datei: Path) -> str:
    return datei.resolve().relative_to(ROOT).with_suffix("").as_posix().replace("/", ".")


def modul_datei(modul: str) -> Path:
    return ROOT / (modul.replace(".", "/") + ".lean")


# `import X`, auch `public import X`, `meta import X`, `import all X`, `import runtime X`
IMPORT = re.compile(r"^(?:(?:public|private|meta)\s+)*import\s+(?:(?:all|runtime)\s+)*(\S+)", re.M)


def importe(modul: str) -> list[str]:
    """Importe eines Moduls des Repos (nur solche, deren Quelle im Repo liegt)."""
    d = modul_datei(modul)
    if not d.exists():
        return []
    return [i for i in re.findall(IMPORT, d.read_text(encoding="utf-8")) if modul_datei(i).exists()]


def vorfahren(modul: str, gesehen: set[str] | None = None) -> set[str]:
    """Alle (mittelbaren) Importe im Repo."""
    gesehen = set() if gesehen is None else gesehen
    for i in importe(modul):
        if i not in gesehen:
            gesehen.add(i)
            vorfahren(i, gesehen)
    return gesehen


def zwischen(mutiert: str, satz: str) -> list[str]:
    """Module strikt zwischen dem mutierten und dem Satzmodul (hängen vom mutierten ab, werden vom Satzmodul gebraucht),
    in Übersetzungsreihenfolge."""
    kandidaten = [n for n in vorfahren(satz) if n != mutiert and mutiert in vorfahren(n)]
    reihe: list[str] = []

    def besuche(n: str) -> None:
        if n in reihe or n not in kandidaten:
            return
        for i in importe(n):
            besuche(i)
        reihe.append(n)
    for n in sorted(kandidaten):
        besuche(n)
    return reihe


def build_warnung(module: list[str]) -> str | None:
    """Warnung, wenn der Build (`.olean`) nicht zu den Quellen der Module (samt Importen) passt, sonst `None`.
    `lake build --no-build` vergleicht die Spuren (Hashes der Quellen und Importe) und baut nichts; bei veraltetem Stand
    legt Lake nur eine `….trace.nobuild`-Datei neben die Spur."""
    try:
        r = subprocess.run(["lake", "build", "--no-build", *module], cwd=ROOT, capture_output=True, text=True, timeout=300)
    except (OSError, subprocess.TimeoutExpired) as e:
        return f"Build-Aktualität nicht prüfbar ({e.__class__.__name__}); vorher `lake build {' '.join(module)}` ausführen."
    if r.returncode == 0:
        return None
    alt = sorted(set(re.findall(r"Building (\S+)", r.stdout + r.stderr)))
    if r.returncode == 3 or alt:
        return (f"Der Build ist veraltet ({len(alt)} Modul(e) neu zu bauen: {', '.join(alt[:5])}{' …' if len(alt) > 5 else ''}). "
                f"Die Ergebnisse gelten für die alten `.olean`, nicht für die Quellen: erst `lake build {' '.join(module)}`.")
    return f"Build-Aktualität nicht prüfbar (lake Ausgang {r.returncode}); vorher `lake build {' '.join(module)}` ausführen."


class Arbeitsplatz:
    """Ein Arbeitsverzeichnis je Thread: `src/` (Quellen mit Modulpfad) und `lib/` (Spiegel der `.olean` des Baus als
    Symlinks; Lean sucht ein Paket nur im ersten Pfad, der es enthält, also muss der Spiegel vollständig sein)."""

    def __init__(self, wurzel: Path, lean_path: list[str], paket: str):
        self.src, self.lib = wurzel / "src", wurzel / "lib"
        shutil.rmtree(wurzel, ignore_errors=True)
        self.src.mkdir(parents=True)
        bau = next(Path(p) for p in lean_path if (Path(p) / paket).is_dir())
        for ordner, _, dateien in os.walk(bau / paket):
            rel = Path(ordner).relative_to(bau)
            (self.lib / rel).mkdir(parents=True, exist_ok=True)
            for f in dateien:
                if f.endswith(".olean"):
                    (self.lib / rel / f).symlink_to(Path(ordner).resolve() / f)
        self.bau = bau
        self.lean_path = ":".join([str(self.lib)] + lean_path)

    def olean(self, modul: str) -> Path:
        return self.lib / (modul.replace(".", "/") + ".olean")

    def quelle(self, modul: str) -> Path:
        return self.src / (modul.replace(".", "/") + ".lean")

    def uebersetze(self, lean: list[str], modul: str, text: str) -> tuple[int, list[int]]:
        """Übersetzt `text` als Modul `modul` zu einer `.olean` im Spiegel (ersetzt den Symlink)."""
        q, o = self.quelle(modul), self.olean(modul)
        q.parent.mkdir(parents=True, exist_ok=True)
        q.write_text(text, encoding="utf-8")
        o.unlink(missing_ok=True)
        rc, fz, _ = lean_lauf(q, lean, self.lean_path, self.src, o)
        return rc, fz

    def zuruecksetzen(self, modul: str) -> None:
        o = self.olean(modul)
        o.unlink(missing_ok=True)
        orig = self.bau / (modul.replace(".", "/") + ".olean")
        if orig.exists():
            o.symlink_to(orig.resolve())


def pruefen_module(datei: Path, saetze_in: list[Path], mut: Path, jobs: int, nur: set[str] | None, nur_zaehlen: bool,
                   ohne: list[str] | None = None, zwischen_neu: bool = False, stichprobe: int | None = None,
                   seed: int = 0, build_pruefen: bool = True) -> dict:
    """Mutanten in `datei`, geprüft werden die Sätze in `saetze_in` (und die in `datei` selbst)."""
    src = datei.read_text(encoding="utf-8")
    zeilen = src.split("\n")
    dekl = deklarationen(zeilen)
    ms = mutanten(src, nur, ohne)
    ergebnis: dict = {"datei": datei.as_posix(), "saetze_in": [s.as_posix() for s in saetze_in], "mutanten": len(ms)}
    if stichprobe is not None and len(ms) > stichprobe:
        ergebnis.update({"stichprobe": stichprobe, "mutanten_gesamt": len(ms)})
        ms = [ms[i] for i in sorted(random.Random(seed).sample(range(len(ms)), stichprobe))]
        ergebnis["mutanten"] = len(ms)
    if nur_zaehlen:
        ergebnis["arten"] = {a: sum(m.art == a for m in ms) for a in sorted({m.art for m in ms})}
        return ergebnis
    modul = modulname(datei)
    satz_moduln = [modulname(s) for s in saetze_in]
    # Ein Satzmodul, das das mutierte Modul nicht (mittelbar) importiert, würde gegen die unveränderten `.olean` geprüft:
    # jeder Mutant „überlebte“ ohne Warnung.
    for sm in satz_moduln:
        if sm != modul and modul not in vorfahren(sm):
            ergebnis["fehler"] = (f"{sm} importiert {modul} nicht (auch nicht mittelbar): die Sätze sähen den Mutanten nie. "
                                  "Falsche Datei bei --saetze-in?")
            return ergebnis
    satz_dekl = {sm: deklarationen(s.read_text(encoding="utf-8").split("\n")) for sm, s in zip(satz_moduln, saetze_in)}
    dazwischen = {sm: [n for n in zwischen(modul, sm) if n != modul] for sm in satz_moduln}
    folge = {sm: (dazwischen[sm] if zwischen_neu else []) for sm in satz_moduln}
    if not zwischen_neu:
        offen = sorted({n for sm in satz_moduln for n in dazwischen[sm]})
        if offen:
            je = {n: sum(d.art in ("theorem", "lemma") for d in deklarationen(modul_datei(n).read_text(encoding="utf-8").split("\n")))
                  for n in offen}
            ergebnis["zwischen_unveraendert"] = je
            ergebnis.setdefault("warnungen", []).append(
                "Zwischenmodul(e) bleiben unverändert (ohne --zwischen-neu): "
                + ", ".join(f"{n} ({k} Sätze)" for n, k in je.items())
                + ". Ihre Sätze zählen nicht, und was dort schon ausgewertet steht (decide, simp-Lemmata, Makros) merkt den "
                "Mutanten nicht: ein Überlebender kann daran liegen, vor dem Erklären einmal mit --zwischen-neu prüfen.")
    lean, pfad = lean_umgebung()
    if not lean or not pfad:
        ergebnis["fehler"] = "lean oder LEAN_PATH nicht gefunden (`lake env` geht nicht)"
        return ergebnis
    if build_pruefen:
        w = build_warnung(satz_moduln)
        if w:
            ergebnis.setdefault("warnungen", []).append(w)
    # Original: Schema und alle Satzdateien müssen unverändert übersetzen
    for f in [datei, *saetze_in]:
        rc, _, aus = lean_lauf(f.resolve(), [lean], pfad)
        if rc != 0:
            ergebnis["fehler"] = f"Original {f.as_posix()} übersetzt nicht: {aus[:500]}"
            return ergebnis
    # Arbeitsverzeichnisse: eindeutig je Lauf (zwei Läufe mit demselben --mut stören sich nicht), am Ende entfernt
    ziel_modul = mut / modul
    ziel_modul.mkdir(parents=True, exist_ok=True)
    ziel = Path(tempfile.mkdtemp(prefix="lauf-", dir=ziel_modul))
    plaetze: queue.Queue = queue.Queue()
    try:
        for k in range(jobs):
            plaetze.put(Arbeitsplatz(ziel / f"w{k}", pfad.split(":"), modul.split(".")[0]))

        def lauf(m: Mutant) -> Mutant:
            platz = plaetze.get()
            bearbeitet: list[str] = []
            try:
                z = zeilen[:]
                z[m.zeile - 1] = m.neu
                bearbeitet.append(modul)
                rc, fehler = platz.uebersetze([lean], modul, "\n".join(z))
                auswerten(m, fehler, dekl)
                if m.status != "ueberlebt":
                    return m   # ungültig, oder schon von den Sätzen der Datei selbst getötet (dann fehlt die .olean)
                gebrochen: set[str] = set()
                ungueltig = zeit = False

                def einlesen(fehler: list[int], d: list[Dekl]) -> None:
                    nonlocal ungueltig, zeit
                    t = Mutant(m.nr, m.art, m.zeile, m.dekl, m.alt, m.neu)
                    auswerten(t, fehler, d)
                    ungueltig |= t.status == "ungueltig"
                    zeit |= t.zeit
                    gebrochen.update(t.gebrochen)
                fehlt = False   # eine übersetzte Zwischen-`.olean` fehlt (Fehler in dem Modul): weiter prüfen ist sinnlos
                for sm, sd in zip(satz_moduln, saetze_in):
                    for n in folge[sm]:   # Module dazwischen gegen den Mutanten neu übersetzen
                        if n in bearbeitet:
                            continue
                        bearbeitet.append(n)
                        text = modul_datei(n).read_text(encoding="utf-8")
                        rc, fehler = platz.uebersetze([lean], n, text)
                        einlesen(fehler, deklarationen(text.split("\n")))
                        fehlt = fehlt or rc != 0
                    if fehlt:
                        break
                    _, fehler, _ = lean_lauf(sd.resolve(), [lean], platz.lean_path)
                    einlesen(fehler, satz_dekl[sm])
                if ungueltig:
                    m.status, m.gebrochen, m.zeit = "ungueltig", [], zeit
                else:
                    m.status, m.gebrochen = ("getoetet" if gebrochen else "ueberlebt"), sorted(gebrochen)
                return m
            finally:
                for n in bearbeitet:
                    platz.zuruecksetzen(n)
                plaetze.put(platz)

        # Probe mit der unveränderten Quelle gegen den Spiegel: Importfehler im Aufbau (fehlende .olean, falscher Pfad)
        # zeigen sich hier einmal, statt als lauter „ungültige“ Mutanten
        if ms:
            probe = lauf(Mutant(-1, "probe", 1, "", zeilen[0], zeilen[0]))
            if probe.status != "ueberlebt":
                ergebnis["fehler"] = ("Probe mit der unveränderten Quelle gegen den Spiegel der .olean schlägt fehl "
                                      f"({probe.status}{', ' + ', '.join(probe.gebrochen) if probe.gebrochen else ''}): "
                                      "Importpfad oder Build prüfen (vorher `lake build`).")
                return ergebnis
        ms = parallel(lauf, ms, jobs)
    except BaseException:
        _abbrechen()   # Ctrl-C u. Ä.: laufende Lean-Aufrufe beenden, bevor das Verzeichnis verschwindet
        raise
    finally:
        shutil.rmtree(ziel, ignore_errors=True)
        try:
            ziel_modul.rmdir()   # nur wenn leer (ein anderer Lauf mit demselben --mut kann darin arbeiten)
        except OSError:
            pass
    saetze = [d.name for d in dekl if d.art in ("theorem", "lemma")]
    for sm in satz_moduln:
        saetze += [d.name for d in satz_dekl[sm] if d.art in ("theorem", "lemma") and d.name not in saetze]
        for n in folge[sm]:   # Sätze der miterneuerten Zwischenmodule zählen mit
            saetze += [d.name for d in deklarationen(modul_datei(n).read_text(encoding="utf-8").split("\n"))
                       if d.art in ("theorem", "lemma") and d.name not in saetze]
    return _bericht(ergebnis, ms, dekl, saetze, nur, ohne)


def main(argv: list[str]) -> int:
    global ZEIT
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("dateien", nargs="+")
    ap.add_argument("--mut", default=os.environ.get("MUT", ""), help="Verzeichnis für Kopien (Pflicht außer --nur-zaehlen)")
    ap.add_argument("-j", type=int, default=2, help="parallele Läufe (Vorgabe 2, im Projekt höchstens 2; Obergrenze 4)")
    ap.add_argument("--def", dest="defs", action="append", help="nur diese Definition(en)")
    ap.add_argument("--json", help="Bericht als JSON-Datei")
    ap.add_argument("--nur-zaehlen", action="store_true")
    ap.add_argument("--ohne", action="append", default=None, metavar="MUSTER",
                    help=f"Definitionen nicht mutieren (Glob, mehrfach; Vorgabe: {' '.join(OHNE_STANDARD)})")
    ap.add_argument("--saetze-in", dest="saetze_in", action="append", metavar="DATEI",
                    help="Sätze liegen in diesem Modul (mehrfach): Mutanten in den Dateien, geprüft gegen diese Sätze (Gruppen)")
    ap.add_argument("--zwischen-neu", action="store_true",
                    help="mit --saetze-in: Module zwischen mutiertem und Satzmodul je Mutant mit übersetzen (langsam)")
    ap.add_argument("--daten-stichprobe", type=int, metavar="N",
                    help="mit --saetze-in: Datenmodule (…Daten.lean) nur mit N zufälligen Mutanten mutieren; ohne die Angabe nie")
    ap.add_argument("--zeit", type=int, default=ZEIT, metavar="SEKUNDEN",
                    help=f"Zeitlimit je Lean-Aufruf (Vorgabe {ZEIT}); wer es überschreitet, macht den Mutanten ungültig (eigene Zählung)")
    ap.add_argument("--keine-buildpruefung", action="store_true",
                    help="mit --saetze-in: nicht mit `lake build --no-build` prüfen, ob der Build zu den Quellen passt")
    ap.add_argument("--seed", type=int, default=0, help="Zufallssaat der Stichprobe (Vorgabe 0)")
    ap.add_argument("--alle", action="store_true", help="auch Musterfälle und Beispiele mutieren (keine Vorgabe für --ohne)")
    a = ap.parse_args(argv)
    if not a.nur_zaehlen and not a.mut:
        ap.error("--mut VERZEICHNIS fehlt")
    jobs = max(1, min(a.j, 4))
    ZEIT = max(1, a.zeit)
    try:
        return _lauf(a, jobs)
    except KeyboardInterrupt:
        _abbrechen()
        print("abgebrochen (Ctrl-C): laufende Lean-Aufrufe beendet, Arbeitsverzeichnisse entfernt", file=sys.stderr)
        return 130


def _lauf(a: argparse.Namespace, jobs: int) -> int:
    berichte = []
    rc = 0
    for f in a.dateien:
        ohne = (a.ohne or []) + ([] if a.alle else OHNE_STANDARD)
        if a.saetze_in:
            daten = Path(f).stem.endswith("Daten")
            if daten and not a.daten_stichprobe and not a.nur_zaehlen:
                print(f"{f}: Datenmodul nicht mutiert (nur mit --daten-stichprobe N)")
                continue
            e = pruefen_module(Path(f), [Path(x) for x in a.saetze_in], Path(a.mut or "."), jobs,
                               set(a.defs) if a.defs else None, a.nur_zaehlen, ohne, a.zwischen_neu,
                               a.daten_stichprobe if daten else None, a.seed, not a.keine_buildpruefung)
        else:
            e = pruefen(Path(f), Path(a.mut or "."), jobs, set(a.defs) if a.defs else None, a.nur_zaehlen, ohne)
        berichte.append(e)
        for w in e.get("warnungen", []):
            print(f"{f}: WARNUNG: {w}", file=sys.stderr)
        if "fehler" in e:
            print(f"{f}: {e['fehler']}")
            rc = 2
            continue
        if a.nur_zaehlen:
            print(f"{f}: {e['mutanten']} Mutanten {e['arten']}")
            continue
        if "stichprobe" in e:
            print(f"{f}: Stichprobe {e['mutanten']} von {e['mutanten_gesamt']} Mutanten")
        print(f"{f}: {e['mutanten']} Mutanten, {e['gueltig']} gültig, {e['getoetet']} getötet, "
              f"{len(e['ueberlebt'])} überlebt, {e['ungueltig']} ungültig (Fehler in einer Definition"
              f"{', davon ' + str(e['ungueltig_zeit']) + ' Zeitlimit' if e['ungueltig_zeit'] else ''})")
        print(f"  Sätze ohne brechenden Mutanten ({len(e['saetze_ohne_bruch'])}/{len(e['saetze'])}): "
              f"{', '.join(e['saetze_ohne_bruch']) or '–'}")
        print(f"  Definitionen ohne Killer ({len(e['defs_ohne_killer'])}): {', '.join(e['defs_ohne_killer']) or '–'}")
        if e["defs_ohne_mutant"]:
            print(f"  Definitionen ohne gültigen Mutanten: {', '.join(e['defs_ohne_mutant'])}")
        if e.get("ausgenommen"):
            print(f"  nicht mutiert (--ohne): {', '.join(e['ausgenommen'])}")
        for u in e["ueberlebt"]:
            print(f"  überlebt {f}:{u['zeile']} [{u['art']}] {u['def']}: {u['alt'][:90]}  →  {u['neu'][:90]}")
        if e["saetze_ohne_bruch"] or e["defs_ohne_killer"] or e["ueberlebt"]:
            rc = max(rc, 1)
    if a.saetze_in and len([b for b in berichte if "saetze" in b]) > 1:
        ganz = [b for b in berichte if "saetze" in b]
        alle = {s for b in ganz for s in b["saetze"]}
        offen = sorted(s for s in alle if not any(b["saetze"].get(s) for b in ganz))
        print(f"alle Dateien zusammen: {sum(b['mutanten'] for b in ganz)} Mutanten, {sum(b['getoetet'] for b in ganz)} getötet, "
              f"{sum(len(b['ueberlebt']) for b in ganz)} überlebt, {sum(b['ungueltig'] for b in ganz)} ungültig; "
              f"Sätze ohne brechenden Mutanten ({len(offen)}/{len(alle)}): {', '.join(offen) or '–'}")
    if a.json:
        Path(a.json).write_text(json.dumps(berichte, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
