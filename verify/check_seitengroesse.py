#!/usr/bin/env python3
"""Größenwächter der Webseite (AGENTS.md 3b, Issue #918): misst jede erzeugte HTML-Datei.

    python3 verify/check_seitengroesse.py AUSGABE               # prüfen; Ausgang 1 bei Überschreitung
    python3 verify/check_seitengroesse.py AUSGABE --aktualisieren   # verify/seitengroesse.json neu schreiben (nur Senken)

Regel: Eine Seite ist höchstens 100 KB (102 400 Byte) groß. Die bekannten größeren Seiten stehen mit ihrer Größe in
`verify/seitengroesse.json` (Ausnahmeliste, Ratchet wie `verify/bool_defaults.json`): Eine Seite der Liste darf nicht über ihre
Grenze wachsen, nur schrumpfen. Fällt sie auf 100 KB oder darunter, wird sie aus der Liste entfernt. Eine Seite, die nicht in der
Liste steht, darf die Grenze von 100 KB nicht überschreiten (eine neue große Seite wird nicht aufgenommen: sie wird eine Übersicht
mit Unterseiten). `--aktualisieren` senkt die Grenzen auf die gemessenen Werte und entfernt erledigte Einträge; es nimmt nie eine
Seite neu auf und hebt nie eine Grenze. Die Datei gehört in denselben Commit.

Ausnahme für Seiten, die aus einem Sitzungsprotokoll wachsen (heute nur `plan.html` aus `PLAN.md`; jede Sitzung ergänzt ein paar
Zeilen, ein harter Ratchet würde bei jeder Ergänzung anschlagen): Sie stehen unter `"wachsend"` mit einer **Obergrenze** und einer
Begründung (`{"grenze": Byte, "grund": "..."}`). Sie dürfen bis zur Obergrenze wachsen; wird sie überschritten, ist das ein Fehler.
Die Obergrenze hebt nur ein Mensch oder Agent von Hand an (bewusst, mit neuer Begründung im selben Commit); `--aktualisieren` ändert sie
nie, entfernt den Eintrag nur, wenn die Seite unter 100 KB fällt. Das Gate meldet, wenn die Reserve unter 5 % der Obergrenze liegt.

AUSGABE ist das Verzeichnis, in das `site/build.py` die Seiten schreibt; `docs/` (doc-gen4) und `leanviz/` zählen nicht, sie
erzeugt nicht der Seitenbau. `verify/check_seitengroesse.sh` baut die Seiten (immer gleich, damit die Größen überall übereinstimmen)
und ruft dieses Skript auf.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

LISTE = Path(__file__).resolve().parent / "seitengroesse.json"
GRENZE = 100 * 1024  # 102 400 Byte
UEBERSPRINGEN = ("docs", "leanviz")
OHNE_GRENZE = ("gesetze/alle.html", "spannungen.html")  # vollständige Listen, gewollt auf einer Seite (Haralds Entscheidung 14. 12. 2026; spannungen.html seit 15. 12. 2026 nach seiner Regel „Listen nicht nach Länge zerlegen“)
OHNE_GRENZE_VORSATZ = ("inhalt/",)  # Modultabellen je Gesetz und Thema: Listen werden nicht nach Länge zerlegt (Haralds Entscheidung 15. 12. 2026)


def messen(ausgabe: Path) -> dict[str, int]:
    """Seite (Pfad relativ zu AUSGABE) → Größe in Byte, für jede HTML-Datei außer `docs/`, `leanviz/` und `OHNE_GRENZE`."""
    groessen = {}
    for p in sorted(ausgabe.rglob("*.html")):
        rel = p.relative_to(ausgabe)
        if rel.parts[0] in UEBERSPRINGEN or rel.as_posix() in OHNE_GRENZE or rel.as_posix().startswith(OHNE_GRENZE_VORSATZ):
            continue
        groessen[rel.as_posix()] = p.stat().st_size
    return groessen


def kb(n: int) -> str:
    return f"{n / 1024:,.1f} KB".replace(",", " ")


def lade_liste() -> tuple[dict, dict[str, int], dict[str, dict]]:
    """Liest `seitengroesse.json`: (ganze Datei, `seiten` (Seite → Grenze), `wachsend` (Seite → {grenze, grund}))."""
    liste = json.loads(LISTE.read_text(encoding="utf-8")) if LISTE.exists() else {"seiten": {}}
    ausnahmen: dict[str, int] = liste["seiten"]
    wachsend: dict[str, dict] = liste.get("wachsend", {})
    for s, w in wachsend.items():
        if s in ausnahmen:
            print(f"FEHLER: {s} steht in `seiten` und in `wachsend` ({LISTE.name})")
            raise SystemExit(2)
        if not isinstance(w.get("grenze"), int) or not str(w.get("grund", "")).strip():
            print(f"FEHLER: {LISTE.name}: `wachsend` braucht für {s} eine ganze Zahl `grenze` und einen Text `grund`")
            raise SystemExit(2)
    return liste, ausnahmen, wachsend


def tabelle(zeilen: list[tuple[str, int, int | None, str]]) -> str:
    breite = max([len(z[0]) for z in zeilen] + [5])
    aus = [f"{'Seite':<{breite}} | {'Größe (Byte)':>12} | {'Grenze (Byte)':>13} | Stand"]
    aus.append("-" * len(aus[0]))
    for seite, groesse, grenze, status in zeilen:
        g = f"{grenze:>13}" if grenze is not None else f"{GRENZE:>13}"
        aus.append(f"{seite:<{breite}} | {groesse:>12} | {g} | {status}")
    return "\n".join(aus)


def main(argv: list[str]) -> int:
    args = [a for a in argv if not a.startswith("--")]
    aktualisieren = "--aktualisieren" in argv
    if len(args) != 1 or any(a.startswith("--") and a != "--aktualisieren" for a in argv):
        print(__doc__)
        return 2
    ausgabe = Path(args[0])
    if not ausgabe.is_dir():
        print(f"FEHLER: {ausgabe} ist kein Verzeichnis (zuerst site/build.py ausführen)")
        return 2
    groessen = messen(ausgabe)
    if not groessen:
        print(f"FEHLER: keine HTML-Dateien in {ausgabe}")
        return 2
    liste, ausnahmen, wachsend = lade_liste()

    fehler: list[str] = []
    hinweise: list[str] = []
    zeilen: list[tuple[str, int, int | None, str]] = []
    for seite, g in groessen.items():
        if seite in wachsend:
            grenze = wachsend[seite]["grenze"]
            if g > grenze:
                fehler.append(f"{seite}: {g} Byte, über der Obergrenze der wachsenden Seiten ({grenze} Byte; {g - grenze} Byte zu viel). "
                              "Erledigte Teile auslagern oder die Seite zerlegen (AGENTS.md 3b, #919); nur wenn das nicht geht, die "
                              f"Obergrenze in {LISTE.name} bewusst anheben und `grund` aktualisieren.")
                zeilen.append((seite, g, grenze, "ZU GROSS (Obergrenze überschritten)"))
            elif g <= GRENZE:
                hinweise.append(f"{seite}: {g} Byte, unter 100 KB; aus `wachsend` entfernen (--aktualisieren)")
                zeilen.append((seite, g, grenze, "unter 100 KB, Eintrag entfernen"))
            elif grenze - g < grenze // 20:
                hinweise.append(f"{seite}: {g} Byte, Reserve nur noch {grenze - g} Byte bis zur Obergrenze {grenze}; "
                                "erledigte Teile auslagern (AGENTS.md 3b)")
                zeilen.append((seite, g, grenze, f"wachsend, Reserve {grenze - g} Byte (knapp)"))
            else:
                zeilen.append((seite, g, grenze, f"wachsend, Reserve {grenze - g} Byte"))
            continue
        grenze = ausnahmen.get(seite)
        if grenze is None:
            if g > GRENZE:
                fehler.append(f"{seite}: {g} Byte ({kb(g)}) über der Grenze von {GRENZE} Byte (100 KB), und nicht in der Ausnahmeliste. "
                              "Die Seite zu einer Übersicht mit Unterseiten machen (AGENTS.md 3b).")
                zeilen.append((seite, g, None, "ZU GROSS (neue Seite)"))
            continue
        if g > grenze:
            fehler.append(f"{seite}: {g} Byte, über der Grenze der Ausnahmeliste ({grenze} Byte); die Seite ist um {g - grenze} Byte "
                          "gewachsen. Sie darf nur schrumpfen (AGENTS.md 3b, #918).")
            zeilen.append((seite, g, grenze, "ZU GROSS (gewachsen)"))
        elif g <= GRENZE:
            hinweise.append(f"{seite}: {g} Byte, unter 100 KB; aus der Ausnahmeliste entfernen (--aktualisieren)")
            zeilen.append((seite, g, grenze, "unter 100 KB, Eintrag entfernen"))
        elif g < grenze:
            hinweise.append(f"{seite}: {g} Byte statt {grenze}; Grenze kann gesenkt werden (--aktualisieren)")
            zeilen.append((seite, g, grenze, "geschrumpft, Grenze senken"))
        else:
            zeilen.append((seite, g, grenze, "Ausnahme, unverändert"))
    for seite in sorted((set(ausnahmen) | set(wachsend)) - set(groessen)):
        hinweise.append(f"{seite}: Seite gibt es nicht mehr; aus der Ausnahmeliste entfernen (--aktualisieren)")

    zeilen.sort(key=lambda z: -z[1])
    print(tabelle(zeilen) if zeilen else "Keine Seite über 100 KB.")
    print(f"\n{len(groessen)} Seiten gemessen, größte {max(groessen.values())} Byte; {len(ausnahmen)} Seiten in der Ausnahmeliste "
          f"und {len(wachsend)} unter `wachsend` (Grenze für alle anderen: {GRENZE} Byte).")

    if aktualisieren:
        if fehler:
            for f in fehler:
                print("FEHLER:", f)
            print("FEHLER: Die Liste wird nicht geschrieben, solange eine Seite zu groß ist (die Liste hebt nie eine Grenze an).")
            return 1
        neu = {s: min(g, ausnahmen[s]) for s, g in sorted(groessen.items(), key=lambda x: x[0]) if s in ausnahmen and g > GRENZE}
        liste["seiten"] = neu
        if wachsend:
            liste["wachsend"] = {s: w for s, w in wachsend.items() if s in groessen and groessen[s] > GRENZE}
        LISTE.write_text(json.dumps(liste, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
        print(f"OK: {LISTE.name} geschrieben, {len(neu)} Seiten ({len(ausnahmen) - len(neu)} weniger).")
        return 0
    for h in hinweise:
        print("Hinweis:", h)
    for f in fehler:
        print("FEHLER:", f)
    if fehler:
        print(f"FEHLER: {len(fehler)} Verstöße gegen die Seitengröße")
        return 1
    print("OK: keine Seite über ihrer Grenze")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
