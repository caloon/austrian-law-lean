#!/usr/bin/env python3
"""Mutationsprüfung: Wie fest binden die Sätze eines Moduls seine Definitionen? Ein Werkzeug mit festen Mutationsarten
und einem Zählkriterium.

Aufruf (aus dem Repo-Wurzelverzeichnis, nach `lake build` der importierten Module):

    python3 tools/mutiere.py AustrianLawLean/ABGB/X.lean [weitere …] --mut /tmp/mut/p25 [-j 2] [--json bericht.json]
    python3 tools/mutiere.py … --nur-zaehlen          # nur die Mutanten zählen, nichts bauen
    python3 tools/mutiere.py … --def verkaufZulaessig  # nur diese Definition(en)
    python3 tools/mutiere.py … --ohne 'fall*'          # Definitionen ausnehmen (Glob); Vorgabe: muster*, beispiel*
    python3 tools/mutiere.py … --alle                  # auch Musterfälle und Beispiele mutieren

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
import re
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass, field
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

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


def lean_lauf(datei: Path) -> tuple[int, list[int], str]:
    befehl = ["tools/begrenzt.sh", "lake", "env", "lean", "-M", "2048", str(datei)]
    r = subprocess.run(befehl, cwd=ROOT, capture_output=True, text=True, env={**os.environ})
    aus = r.stdout + r.stderr
    name = re.escape(str(datei))
    zeilen = [int(x) for x in re.findall(name + r":(\d+):\d+: error", aus)]
    if r.returncode != 0 and not zeilen:
        zeilen = [-1]  # Abbruch ohne Zeile (Speicher, Zeit): als Fehler außerhalb jedes Satzes
    return r.returncode, zeilen, aus


def auswerten(m: Mutant, fehlerzeilen: list[int], dekl: list[Dekl]) -> None:
    if not fehlerzeilen:
        m.status = "ueberlebt"
        return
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

    with ThreadPoolExecutor(max_workers=jobs) as ex:
        ms = list(ex.map(lauf, ms))
    saetze = [d.name for d in dekl if d.art in ("theorem", "lemma")]
    gebrochen = {s for m in ms for s in m.gebrochen}
    defs = [d.name for d in dekl if d.art in ("def", "abbrev") and (nur or not ausgenommen(d.name, ohne))]
    ergebnis["ausgenommen"] = [d.name for d in dekl if d.art in ("def", "abbrev") and not nur and ausgenommen(d.name, ohne)]
    gueltig_je_def = {d: [m for m in ms if m.dekl == d and m.status != "ungueltig"] for d in defs}
    ergebnis.update({
        "gueltig": sum(m.status != "ungueltig" for m in ms),
        "getoetet": sum(m.status == "getoetet" for m in ms),
        "ueberlebt": [{"zeile": m.zeile, "def": m.dekl, "art": m.art, "alt": m.alt.strip(), "neu": m.neu.strip()}
                      for m in ms if m.status == "ueberlebt"],
        "ungueltig": sum(m.status == "ungueltig" for m in ms),
        "saetze": {s: s in gebrochen for s in saetze},
        "saetze_ohne_bruch": [s for s in saetze if s not in gebrochen],
        "defs_ohne_killer": [d for d, l in gueltig_je_def.items() if l and not any(m.status == "getoetet" for m in l)],
        "defs_ohne_mutant": [d for d, l in gueltig_je_def.items() if not l],
    })
    return ergebnis


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("dateien", nargs="+")
    ap.add_argument("--mut", default=os.environ.get("MUT", ""), help="Verzeichnis für Kopien (Pflicht außer --nur-zaehlen)")
    ap.add_argument("-j", type=int, default=2, help="parallele Läufe (höchstens 4)")
    ap.add_argument("--def", dest="defs", action="append", help="nur diese Definition(en)")
    ap.add_argument("--json", help="Bericht als JSON-Datei")
    ap.add_argument("--nur-zaehlen", action="store_true")
    ap.add_argument("--ohne", action="append", default=None, metavar="MUSTER",
                    help=f"Definitionen nicht mutieren (Glob, mehrfach; Vorgabe: {' '.join(OHNE_STANDARD)})")
    ap.add_argument("--alle", action="store_true", help="auch Musterfälle und Beispiele mutieren (keine Vorgabe für --ohne)")
    a = ap.parse_args(argv)
    if not a.nur_zaehlen and not a.mut:
        ap.error("--mut VERZEICHNIS fehlt")
    jobs = max(1, min(a.j, 4))
    berichte = []
    rc = 0
    for f in a.dateien:
        ohne = (a.ohne or []) + ([] if a.alle else OHNE_STANDARD)
        e = pruefen(Path(f), Path(a.mut or "."), jobs, set(a.defs) if a.defs else None, a.nur_zaehlen, ohne)
        berichte.append(e)
        if "fehler" in e:
            print(f"{f}: {e['fehler']}")
            rc = 2
            continue
        if a.nur_zaehlen:
            print(f"{f}: {e['mutanten']} Mutanten {e['arten']}")
            continue
        print(f"{f}: {e['mutanten']} Mutanten, {e['gueltig']} gültig, {e['getoetet']} getötet, "
              f"{len(e['ueberlebt'])} überlebt, {e['ungueltig']} ungültig (Fehler in einer Definition)")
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
    if a.json:
        Path(a.json).write_text(json.dumps(berichte, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
