#!/usr/bin/env python3
"""Gate für Issue #903: Dokumenttext (`formularText`) neuer Prüfungsseiten wird aus dem Lean-Wert erzeugt.

Für jede Seite in `site/pruefungen.json` wird die Lean-Datei (Kommentare und Inhalt gewöhnlicher Strings vorher
entfernt, damit sie nichts vortäuschen) geprüft:

* `def formularText` ist eine Funktion mit mindestens einem ausdrücklichen Parameter und dem Ergebnistyp `String`
  (z. B. `def formularText (titel : String) (e : Entwurf) : String :=`), nicht der handgeschriebene, parameterlose
  `def formularText : String :=` (Mutant V37).
* Der Rumpf verwendet einen der Parameter, und zwar, wenn es einen gibt, einen Parameter, der nicht vom Typ `String`
  ist (der Wert, nicht nur der Titel). So hilft `def formularText (_x : Unit) : String := "hand"` nicht.
* Eine `#eval`-Zeile ruft `formularText` mit einem Wert auf (mindestens ein Argument, das kein String-Literal ist).
* Bestehende Altfälle (`ALT_BESTAND`) mit parameterlosem `formularText` sind geduldet, dürfen aber nicht wachsen. Wird
  ein Altfall umgestellt (oder aus `site/pruefungen.json` gestrichen), meldet das Gate „Bestand kann gesenkt werden“
  und bricht ab (Ausgang 1), damit ein umgestellter Altfall nicht unbemerkt zurückfällt: Eintrag aus `ALT_BESTAND`
  streichen.

Grenzen (kleiner Fix, kein Beweis): Das Gate prüft die Form, nicht, ob jeder Satz des Textes zum Wert passt; das
sichern die Gegenbeispiele und der Schnappschuss (`verify/check_snapshots.sh`). Wer das Gate absichtlich umgeht
(etwa den Parameter nur zum Schein verwendet), wird nicht erkannt; blockiert es gewollte Arbeit, wird die Regel
(AGENTS.md 3a) mit Harald besprochen und nicht umgangen.

Aufruf:
    python3 verify/pruefungen_formular_gate.py            # dieses Repo
    python3 verify/pruefungen_formular_gate.py WURZEL     # ein anderer Baum, nur lesend (z. B. ein Worktree)
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

# Bestehende Prüfungsseiten von vor #903 mit parameterlosem `def formularText : String :=`.
# Neue Seiten dürfen hier nicht eingetragen werden; umgestellte Seiten sind zu streichen.
ALT_BESTAND: frozenset[str] = frozenset({
    "AustrianLawLean/Pruefungen/Arbeitsvertragscheck.lean",
    "AustrianLawLean/Pruefungen/Mietvertragscheck.lean",
    "AustrianLawLean/Pruefungen/Rechnung.lean",
    "AustrianLawLean/Pruefungen/Vereinsstatuten.lean",
})

DEF_RE = re.compile(r"(?m)^[ \t]*(?:(?:private|protected|noncomputable|unsafe|partial)\s+)*def\s+formularText\b")
OEFFNER, SCHLIESSER = "([{⟨⦃", ")]}⟩⦄"
CHAR_LITERAL_RE = re.compile(r"'(?:\\.|[^\\'\n])'")
INTERPOLATION = ("s!", "m!", "f!")


def bereinige(text: str) -> str:
    """Entfernt Kommentare (`--`, `/- … -/`, verschachtelt) und ersetzt String-Literale durch `""`.
    Bei interpolierten Strings (`s!"…{ausdruck}…"`) bleiben die Ausdrücke in `{…}` erhalten, damit die Verwendung eines
    Parameters dort zählt. Zeilenumbrüche bleiben erhalten."""

    def string_ab(i: int) -> tuple[int, str]:
        """`text[i]` ist das öffnende `"`; liefert (Index hinter dem schließenden `"`, Code aus den Interpolationen)."""
        interpoliert = text[max(i - 2, 0) : i] in INTERPOLATION
        j, code = i + 1, []
        while j < len(text) and text[j] != '"':
            if text[j] == "\\":
                j += 2
            elif interpoliert and text[j] == "{":
                tiefe, stueck = 1, []
                j += 1
                while j < len(text) and tiefe:
                    if text[j] == '"':
                        j, _ = string_ab(j)
                        stueck.append('""')
                        continue
                    if text[j] == "{":
                        tiefe += 1
                    elif text[j] == "}":
                        tiefe -= 1
                    if tiefe:
                        stueck.append(text[j])
                    j += 1
                code.append("".join(stueck))
            else:
                j += 1
        return j + 1, " ".join(f"( {c} )" for c in code)

    aus: list[str] = []
    i, n = 0, len(text)
    while i < n:
        if text.startswith("/-", i):
            tiefe, i = 1, i + 2
            while i < n and tiefe:
                if text.startswith("/-", i):
                    tiefe, i = tiefe + 1, i + 2
                elif text.startswith("-/", i):
                    tiefe, i = tiefe - 1, i + 2
                else:
                    if text[i] == "\n":
                        aus.append("\n")
                    i += 1
            aus.append(" ")
        elif text.startswith("--", i):
            while i < n and text[i] != "\n":
                i += 1
        elif text[i] == '"':
            ende, code = string_ab(i)
            aus.append('""' + (" " + code if code else ""))
            i = ende
        elif text[i] == "'" and not (i and (text[i - 1].isalnum() or text[i - 1] in "_'")) and (
                m := CHAR_LITERAL_RE.match(text, i)):
            aus.append("'_'")
            i = m.end()
        else:
            aus.append(text[i])
            i += 1
    return "".join(aus)


def _auf_ebene_null(chunk: str, ziel: str) -> int:
    """Index des ersten `ziel` (`:` oder `:=`) außerhalb aller Klammern, sonst -1."""
    tiefe = 0
    for i, c in enumerate(chunk):
        if c in OEFFNER:
            tiefe += 1
        elif c in SCHLIESSER:
            tiefe -= 1
        elif tiefe == 0 and chunk.startswith(ziel, i) and not (ziel == ":" and chunk.startswith(":=", i)):
            return i
    return -1


def _binder(kopf: str) -> list[tuple[list[str], str]]:
    """Ausdrückliche Parameter `(a b : T)` auf oberster Ebene als (Namen, Typ)."""
    ergebnis, tiefe, start = [], 0, 0
    for i, c in enumerate(kopf):
        if c in OEFFNER:
            if tiefe == 0:
                start = i
            tiefe += 1
        elif c in SCHLIESSER:
            tiefe -= 1
            if tiefe == 0 and kopf[start] == "(":
                inhalt = kopf[start + 1 : i]
                k = _auf_ebene_null(inhalt, ":")
                if k >= 0:
                    namen = re.findall(r"[A-Za-z_][\w']*", inhalt[:k])
                    typ = inhalt[k + 1 :]
                    if (a := _auf_ebene_null(typ, ":=")) >= 0:  # Voreinstellung `(x : T := d)`
                        typ = typ[:a]
                    ergebnis.append((namen, typ.strip()))
    return ergebnis


def _args_nach(text: str, ende: int) -> str:
    """Die Argumente eines Aufrufs ab `ende` bis zur schließenden Klammer des Aufrufs bzw. zum Ende der Anweisung."""
    tiefe = 0
    for i in range(ende, len(text)):
        c = text[i]
        if c in OEFFNER:
            tiefe += 1
        elif c in SCHLIESSER:
            tiefe -= 1
            if tiefe < 0:
                return text[ende:i]
    return text[ende:]


def hat_eval_mit_wert(sauber: str) -> bool:
    """Gibt es eine `#eval`-Anweisung mit `formularText …`, deren Argumente mehr als String-Literale enthalten?
    Eine Anweisung reicht bis zur nächsten Zeile ohne Einrückung."""
    for anw in re.finditer(r"#eval\b[^\n]*(?:\n[ \t]+[^\n]*)*", sauber):
        for m in re.finditer(r"\bformularText\b", anw.group(0)):
            args = _args_nach(anw.group(0), m.end()).replace('""', "")
            if re.search(r"[A-Za-z_⟨{\[]", args):
                return True
    return False


def pruefe_text(text: str) -> tuple[str, str]:
    """Beurteilt eine Lean-Datei: `(art, grund)`; `art` ist `ok`, `fehlt`, `parameterlos`, `unbenutzt` oder
    `ohne_eval`."""
    sauber = bereinige(text)
    treffer = list(DEF_RE.finditer(sauber))
    if not treffer:
        return "fehlt", "`def formularText` fehlt"
    for t in treffer:
        rest = sauber[t.end() :]
        ende = re.search(r"\n(?=\S)", rest)
        chunk = rest[: ende.start()] if ende else rest
        z = _auf_ebene_null(chunk, ":=")
        if z < 0:
            return "parameterlos", "Kopf von `def formularText` nicht lesbar (erwartet: `def formularText (x : T) : String :=`)"
        kopf, rumpf = chunk[:z], chunk[z + 2 :]
        d = _auf_ebene_null(kopf, ":")
        parameter, typ = (kopf[:d], kopf[d + 1 :]) if d >= 0 else (kopf, "")
        binder = _binder(parameter)
        if not binder:
            return "parameterlos", "`def formularText` ohne ausdrücklichen Parameter (erwartet: `(x : T)` vor `: String`)"
        if typ.strip() != "String":
            return "parameterlos", f"`def formularText` hat den Ergebnistyp `{typ.strip() or '(keiner)'}` statt `String`"
        werte = [n for namen, t_ in binder if t_ != "String" for n in namen]
        kandidaten = werte or [n for namen, _ in binder for n in namen]
        if not any(re.search(r"(?<![\w.'])" + re.escape(n) + r"(?![\w'])", rumpf) for n in kandidaten if n != "_"):
            return "unbenutzt", ("der Rumpf von `formularText` verwendet keinen "
                                 f"{'Wert-' if werte else ''}Parameter ({', '.join(kandidaten)})")
    if not hat_eval_mit_wert(sauber):
        return "ohne_eval", "keine `#eval`-Zeile ruft `formularText` mit einem Wert auf (nur String-Literale zählen nicht)"
    return "ok", ""


def pruefen(wurzel: Path = ROOT, alt_bestand: frozenset[str] = ALT_BESTAND) -> tuple[list[str], list[str]]:
    """Liefert `(fehler, senkbar)` für alle Seiten in `site/pruefungen.json`; `senkbar` sind Einträge von
    `alt_bestand`, die zu streichen sind (beides führt zu Ausgang 1)."""
    cfg_pfad = wurzel / "site" / "pruefungen.json"
    seiten = json.loads(cfg_pfad.read_text(encoding="utf-8")).get("seiten", [])
    fehler: list[str] = []
    senkbar: list[str] = []
    gesehen: set[str] = set()
    for s in seiten:
        rel = s["datei"]
        gesehen.add(rel)
        pfad = wurzel / rel
        if not pfad.is_file():
            fehler.append(f"{rel}: Datei aus site/pruefungen.json fehlt")
            continue
        art, grund = pruefe_text(pfad.read_text(encoding="utf-8"))
        if art == "ok":
            if rel in alt_bestand:
                senkbar.append(f"{rel}: bereits mit `formularText (x : T) : String` aus dem Wert erzeugt")
        elif art == "parameterlos" and rel in alt_bestand:
            continue  # geduldeter Altfall
        elif art == "parameterlos":
            fehler.append(
                f"{rel}: {grund}; für neue Prüfungsseiten nicht erlaubt (Issue #903: `formularText` aus dem Lean-Wert "
                "erzeugen, AGENTS.md 3a)")
        else:
            fehler.append(f"{rel}: {grund} (Issue #903, AGENTS.md 3a)")
    for alt in sorted(alt_bestand - gesehen):
        senkbar.append(f"{alt}: steht in ALT_BESTAND, aber nicht in site/pruefungen.json")
    return fehler, senkbar


def main(argv: list[str], alt_bestand: frozenset[str] = ALT_BESTAND) -> int:
    if len(argv) > 1 or (argv and argv[0].startswith("-")):
        print(__doc__, file=sys.stderr)
        return 2
    wurzel = Path(argv[0]).resolve() if argv else ROOT
    fehler, senkbar = pruefen(wurzel, alt_bestand)
    for f in fehler:
        print("FEHLER:", f, file=sys.stderr)
    for z in senkbar:
        print(f"FEHLER: Bestand kann gesenkt werden (ALT_BESTAND in verify/pruefungen_formular_gate.py): {z}; "
              "Eintrag streichen und mitcommitten", file=sys.stderr)
    if fehler or senkbar:
        return 1
    print(f"OK: formularText-Gate ({len(alt_bestand)} Altfälle im Bestand)")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
