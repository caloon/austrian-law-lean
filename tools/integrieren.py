#!/usr/bin/env python3
"""Pflegt ein fertiges Arbeitspaket in die gemeinsamen Dateien ein.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/integrieren.py paket/AP06.json [AustrianLawLean/Fragen/Nachbarn.lean …]

Subagenten, die parallel an verschiedenen Paketen arbeiten, ändern nur ihre eigenen neuen Dateien
und beschreiben alles Gemeinsame in einer Übergabedatei `paket/APnn.json` (Format in `PAKET.md`).
Dieses Skript übernimmt daraus:

* `normen` und `judikatur` in den Stand `stand/` (doppelte Einträge werden zusammengeführt; `tools/stand_daten.py`),
* Importe der Dateien des Pakets nach `AustrianLawLean.lean`: alle `.lean`-Pfade, die in der
  Übergabe vorkommen, dazu weitere Dateien von der Kommandozeile (etwa die Fragen-Datei). Dateien
  anderer, noch laufender Pakete bleiben unberührt,
* `readme`-Zeilen in die Tabelle der Module (`site/module.md`, Quelle der Seite „Inhalt“) (Module vor `Jugendschutz.lean`, Fälle und
  Prüfungen jeweils ans Ende ihres Blocks).

* im PLAN die Zeile des Pakets als erledigt markieren (mit `offen`),
* `befund` als Punkt auf der Seite „Befunde“ (`site/befunde.md`, Abschnitt „Neu, noch nicht eingeordnet“).

Danach meldet es zitierte Dokumentnummern, die noch im Stand (`stand/`) fehlen.

**Übergabedateien für Pakete in eigenen Worktrees** (`uebergaben/<Gesetz>-<nr>.json`, im Repo versioniert, eine Datei
je Paket; Format wie oben, dazu `importe`): Damit Merges keine Konflikte in `stand/`, `AustrianLawLean.lean` und
`site/module.md` haben, gilt für diese drei Dateien: Was ein Paket dort ändert, steht vollständig in seiner
Übergabedatei, und beim Merge werden die drei Dateien aus der eigenen Fassung und den Übergabedateien neu erzeugt.

    python3 tools/integrieren.py --uebergabe-schreiben uebergaben/ABGB-25.json [--basis main]
        # im Worktree des Pakets: schreibt die Übergabe aus dem Unterschied der drei Dateien zur Basis
        # (neue oder geänderte Einträge in stand/, neue Importe, neue Zeilen der Modultabelle)
    python3 tools/integrieren.py --trocken uebergaben/ABGB-25.json
        # zeigt, was das Einpflegen ändern würde, ohne zu schreiben (Exit 1, wenn etwas fehlt)
    python3 tools/integrieren.py [--trocken] --entfalten
        # Einträge, die früher fälschlich als ältere Fassung gefaltet wurden (gleiche Bezeichnung, anderes
        # Änderungsgesetz, etwa ABGB „Art. 10“), wieder als eigene Einträge; danach ris.py stand --hash-nachtragen
    python3 tools/integrieren.py [--trocken] --eintraege AustrianLawLean/StGB/Weisungen.lean […]
        # legt für jede Bestimmung der „Fassung:“-Zeile („§ 51 (`NOR40250135`)“, Gesetzesnummer im selben Absatz) den
        # Eintrag in stand/ an oder ergänzt `dateien`; den Hash trägt danach ris.py stand --hash-nachtragen nach
    python3 tools/integrieren.py --nach-merge
        # beim Merge (nach `git merge`, auch mit Konflikten): die drei Dateien = Fassung von HEAD plus alle
        # Übergabedateien, die der gemergte Branch gegenüber der Merge-Basis hinzufügt oder ändert; danach `git add`.
        # Mit Merge-Treiber (tools/git_einrichten.sh, tools/merge_stand.py) bleibt stand/, wie git es gemergt hat,
        # wenn der Treiber nachweislich jede beidseitig geänderte Datei gemergt hat (die Übergaben
        # kommen idempotent dazu); bei echten Konflikten dort bricht es ohne Änderung ab. Lief der Merge ohne Treiber,
        # gilt mit Warnung die alte Regel (HEAD plus Übergaben). Ein Branch von vor der Aufteilung (noch mit stand.json):
        # dessen Änderungen an stand.json je Eintrag auf stand/ (tools/stand_daten.py nachmergen), stand.json entfernt.

Das Einpflegen ist idempotent und von der Reihenfolge der Pakete unabhängig (gleiche Einträge werden zusammengeführt,
neue Importe und Tabellenzeilen kommen hinter die letzte Zeile desselben Gesetzes).
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
if str(ROOT / "tools") not in sys.path:
    sys.path.insert(0, str(ROOT / "tools"))
import stand_daten  # noqa: E402


TROCKEN = False
STAND = "stand"   # Verzeichnis des Rechtsstands (tools/stand_daten.py)
DREI = (STAND, "AustrianLawLean.lean", "site/module.md")


def _gleich_bezeichnet_mehrmals(n: dict, paket: dict) -> bool:
    """Gibt es die Bezeichnung von `n` im Gesetz mehrmals (Übergangsbestimmungen verschiedener Änderungsgesetze, etwa
    „Art. 10“ beim ABGB)? Dann ist ein Eintrag mit anderer Dokumentnummer eine eigene Norm, keine ältere Fassung.
    Belege (offline): die Gesamtfassung im Zwischenspeicher hat die Bezeichnung mehrmals, oder die Übergabe selbst führt
    sie mit mehreren Dokumentnummern."""
    sys.path.insert(0, str(ROOT / "tools"))
    import saetze  # noqa: E402
    pid = saetze.pid_fuer(n.get("art", ""), str(n.get("nummer", "")))
    im_paket = {x.get("dokumentnummer") for x in paket.get("normen", [])
                if x.get("gesetzesnummer") == n.get("gesetzesnummer") and x.get("land") == n.get("land")
                and saetze.pid_fuer(x.get("art", ""), str(x.get("nummer", ""))) == pid}
    if len(im_paket) > 1:
        return True
    if n.get("land") or not n.get("gesetzesnummer"):
        return False
    return sum(1 for p_, _ in saetze.gf_bloecke(n["gesetzesnummer"]) if p_ == pid) > 1


def stand_mergen(paket: dict) -> None:
    s = stand_daten.laden(ROOT)
    for n in paket.get("normen", []):
        alt = next((x for x in s["normen"] if x.get("dokumentnummer") == n.get("dokumentnummer")
                    or n.get("dokumentnummer") in x.get("historisch", [])), None)
        mehrmals = _gleich_bezeichnet_mehrmals(n, paket)
        if alt is not None and alt.get("dokumentnummer") != n.get("dokumentnummer") and mehrmals:
            # früher fälschlich als ältere Fassung gefaltet: wieder ein eigener Eintrag
            alt["historisch"] = [x for x in alt["historisch"] if x != n.get("dokumentnummer")]
            if not alt["historisch"]:
                del alt["historisch"]
            print(f"HINWEIS: {n['dokumentnummer']} war als historisch zu {alt.get('dokumentnummer')} eingetragen; "
                  f"die Bezeichnung {n.get('art')} {n.get('nummer')} gibt es mehrmals, jetzt eigener Eintrag")
            alt = None
        if alt is None and not mehrmals:
            alt = next((x for x in s["normen"]
                        if x.get("gesetzesnummer") == n.get("gesetzesnummer") and x.get("land") == n.get("land")
                        and x.get("art") == n.get("art") and x.get("nummer") == n.get("nummer")), None)
        if isinstance(n.get("bekannt"), str):
            n["bekannt"] = [n["bekannt"]]
        if alt:
            alt["dateien"] = sorted(set(alt.get("dateien", [])) | set(n.get("dateien", [])))
            for k, v in n.items():  # fehlende Felder (Hash nachgetragen, Kurzname …) übernehmen
                if k in ("dateien", "bekannt", "historisch", "dokumentnummer"):
                    continue
                if k not in alt or alt[k] in (None, "", []):
                    alt[k] = v
            if n.get("hash") and alt.get("hash") != n["hash"] and n.get("hash_stand", "") > alt.get("hash_stand", ""):
                for k in ("hash", "hash_art", "hash_stand"):
                    if k in n:
                        alt[k] = n[k]
                print(f"HINWEIS: neuerer Hash für {n.get('dokumentnummer')} übernommen ({n.get('hash_stand')})")
            for k in ("bekannt", "historisch"):
                if n.get(k):
                    alt[k] = sorted(set(alt.get(k, [])) | set(n[k]))
            if n.get("dokumentnummer") and n["dokumentnummer"] != alt.get("dokumentnummer") \
                    and n["dokumentnummer"] not in alt.get("historisch", []):
                # zweite Fassung derselben Norm (meist eine Altfassung zum Vergleich)
                alt["historisch"] = sorted(set(alt.get("historisch", [])) | {n["dokumentnummer"]})
                print(f"HINWEIS: {n['dokumentnummer']} als historisch zu {alt.get('dokumentnummer')} "
                      f"({n.get('kurz')} {n.get('art')} {n.get('nummer')}) eingetragen; Notiz prüfen")
        else:
            s["normen"].append(n)
    for j in paket.get("judikatur", []):
        alt = next((x for x in s["judikatur"] if x["norm"] == j["norm"] and x["gericht"] == j["gericht"]), None)
        if alt:
            alt["dateien"] = sorted(set(alt.get("dateien", [])) | set(j.get("dateien", [])))
        else:
            s["judikatur"].append({"gesichtet": [], **j})
    if TROCKEN:
        return
    stand_daten.speichern(s, ROOT)


FASSUNG_BEST = re.compile(r"(§|Art\.?(?:\s*\d+[a-z]*\s*§)?|Anl(?:age|\.)?)\s*(\d+[a-z]*)\s*\(`(NOR\d{8})`\)")


def eintraege(module: list[str]) -> int:
    """Einträge im Stand (`stand/`) aus den „Fassung:“-Zeilen der Module (Bund): neue Bestimmungen anlegen, `dateien` ergänzen.
    Kurzname aus vorhandenen Einträgen derselben Gesetzesnummer. Danach `ris.py stand --hash-nachtragen --gesetz KURZ`."""
    s = stand_daten.laden(ROOT)
    kurz_zu = {n["gesetzesnummer"]: n["kurz"] for n in s["normen"] if n.get("kurz") and n.get("gesetzesnummer")
               and not n.get("land")}
    normen, rc = [], 0
    for f in module:
        rel = Path(f).resolve().relative_to(ROOT).as_posix() if Path(f).is_absolute() else f
        src = (ROOT / rel).read_text(encoding="utf-8")
        m = re.search(r"^Fassung:.*?(?=\n\s*\n)", src, re.M | re.S)
        if not m:
            print(f"{rel}: keine Zeile „Fassung:“", file=sys.stderr)
            rc = 1
            continue
        g = re.findall(r"Gesetzesnummer[^`\n]{0,20}`(\d{8})`", m.group(0))
        if len(g) != 1 or g[0] not in kurz_zu:
            print(f"{rel}: Gesetzesnummer {'unbekannt' if g else 'fehlt'} ({', '.join(g) or '–'}); Eintrag von Hand anlegen",
                  file=sys.stderr)
            rc = 1
            continue
        for art, nummer, nor in FASSUNG_BEST.findall(m.group(0)):
            art = re.sub(r"\s+", " ", art.strip())
            art = "Art." if art in ("Art", "Art.") else ("Anl." if art.startswith("Anl") else art.replace("Art ", "Art. "))
            normen.append({"kurz": kurz_zu[g[0]], "gesetzesnummer": g[0], "art": art, "nummer": nummer,
                           "dokumentnummer": nor, "dateien": [rel]})
    vorher = {n.get("dokumentnummer") for n in s["normen"]}
    paket = {"normen": normen}
    if TROCKEN:
        for n in normen:
            print(f"(trocken) {'neu' if n['dokumentnummer'] not in vorher else 'dateien'}: {n['kurz']} {n['art']} "
                  f"{n['nummer']} ({n['dokumentnummer']}) {n['dateien'][0]}")
        return rc
    stand_mergen(paket)
    neu = [n for n in normen if n["dokumentnummer"] not in vorher]
    print(f"{len(normen)} Bestimmungen aus {len(module)} Modul(en), {len(neu)} neu in stand/"
          + (f"; jetzt python3 tools/ris.py stand --hash-nachtragen --gesetz {neu[0]['kurz']}" if neu else ""))
    return rc


def entfalten() -> int:
    """Macht Einträge wieder eigenständig, die früher fälschlich als ältere Fassung (`historisch`) gefaltet wurden: eine
    Dokumentnummer unter `historisch`, deren Bezeichnung die Gesamtfassung im Zwischenspeicher mehrmals hat (etwa „Art. 10“
    beim ABGB aus zwei Änderungsgesetzen). Der neue Eintrag bekommt die Dateien, die die Dokumentnummer nennen; den Hash
    trägt danach `python3 tools/ris.py stand --hash-nachtragen --gesetz <KURZ>` nach (über die Dokumentnummer)."""
    sys.path.insert(0, str(ROOT / "tools"))
    import saetze  # noqa: E402
    s = stand_daten.laden(ROOT)
    lean = {f.relative_to(ROOT).as_posix(): f.read_text(encoding="utf-8") for f in (ROOT / "AustrianLawLean").rglob("*.lean")}
    neu = []
    for n in s["normen"]:
        if not n.get("historisch") or n.get("land") or not n.get("gesetzesnummer"):
            continue
        pid = saetze.pid_fuer(n.get("art", ""), str(n.get("nummer", "")))
        if sum(1 for p_, _ in saetze.gf_bloecke(n["gesetzesnummer"]) if p_ == pid) < 2:
            continue
        for h in list(n["historisch"]):
            if any(x.get("dokumentnummer") == h for x in s["normen"]):
                continue
            dateien = sorted(f for f, src in lean.items() if h in src)
            e = {k: n[k] for k in ("kurz", "gesetzesnummer", "art", "nummer") if k in n}
            e.update({"dokumentnummer": h, "dateien": dateien})
            neu.append(e)
            n["historisch"].remove(h)
            print(f"entfaltet: {h} ({n.get('kurz')} {n.get('art')} {n.get('nummer')}) war historisch zu {n['dokumentnummer']}; "
                  f"eigener Eintrag, Dateien: {', '.join(dateien) or 'keine'}")
        if not n["historisch"]:
            del n["historisch"]
    if neu and not TROCKEN:
        s["normen"] += neu
        stand_daten.speichern(s, ROOT)
    print(f"{'(trocken) ' if TROCKEN else ''}{len(neu)} Einträge entfaltet"
          + ("; jetzt python3 tools/ris.py stand --hash-nachtragen --gesetz <KURZ>" if neu else ""))
    return 0


def importe(dateien: list[str]) -> list[str]:
    p = ROOT / "AustrianLawLean.lean"
    t = p.read_text(encoding="utf-8")
    vorhanden = set(re.findall(r"^import (\S+)$", t, re.M))
    neu = []
    for f in sorted(set(dateien)):
        if not (ROOT / f).exists():
            print("FEHLT (Datei):", f)
            continue
        m = f.removesuffix(".lean").replace("/", ".")
        if m not in vorhanden:
            neu.append(m)
    if neu and not TROCKEN:
        zeilen = t.splitlines()
        for m in neu:
            gesetz = ".".join(m.split(".")[:2]) + "."
            gleich = [i for i, z in enumerate(zeilen) if z.startswith(f"import {gesetz}")]
            letzte = max(gleich) if gleich else max(i for i, z in enumerate(zeilen) if z.startswith("import "))
            zeilen.insert(letzte + 1, f"import {m}")
        p.write_text("\n".join(zeilen) + "\n", encoding="utf-8")
    return neu


def readme(zeilen: list[str]) -> list[str]:
    p = ROOT / "site" / "module.md"
    t = p.read_text(encoding="utf-8").splitlines()
    neu = []
    for z in zeilen:
        pfad = re.search(r"\]\((AustrianLawLean/[^)]+)\)", z)
        if z in t or (pfad and any(f"]({pfad.group(1)})" in x for x in t)):
            continue  # Zeile oder Zeile derselben Datei schon da
        neu.append(z)
        if "(AustrianLawLean/Faelle/" in z or "(AustrianLawLean/Pruefungen/" in z:
            block = "(AustrianLawLean/Faelle/" if "Faelle/" in z else "(AustrianLawLean/Pruefungen/"
            i = max(i for i, x in enumerate(t) if block in x and x.startswith("|")) + 1
        else:
            gesetz = re.search(r"\(AustrianLawLean/([^/)]+)/", z)
            gleich = [i for i, x in enumerate(t) if gesetz and x.startswith("|") and f"(AustrianLawLean/{gesetz.group(1)}/" in x]
            i = (max(gleich) + 1) if gleich else next(i for i, x in enumerate(t) if x.startswith("| [`Jugendschutz.lean`]"))
        t.insert(i, z)
    if not TROCKEN:
        p.write_text("\n".join(t) + "\n", encoding="utf-8")
    return neu


def plan(paket: dict, dateien: list[str]) -> None:
    if "ap" not in paket:
        return  # Übergabe eines Pakets ohne AP-Nummer (z. B. ABGB-Pakete): PLAN pflegt der Hauptagent
    p = ROOT / "PLAN.md"
    t = p.read_text(encoding="utf-8")
    m = re.search(rf"^- \*\*(AP {paket['ap']} — [^\n]*?:)\*\*", t, re.M)
    if not m:
        print("PLAN: Zeile nicht gefunden oder schon erledigt")
        return
    liste = ", ".join(f"`{d.removeprefix('AustrianLawLean/')}`" for d in dateien)
    offen = f" Offen: {paket['offen']}" if paket.get("offen") else ""
    neu = f"- ~~**{m.group(1)}**~~ Erledigt ({liste}).{offen} *Ursprünglicher Plan:*"
    p.write_text(t[:m.start()] + neu + t[m.end():], encoding="utf-8")


def befund(text: str) -> None:
    """Hängt einen Befund an `site/befunde.md` an, unter „Neu, noch nicht eingeordnet“ (zum späteren
    Einordnen in die Themengruppen)."""
    if not text:
        return
    p = ROOT / "site" / "befunde.md"
    t = p.read_text(encoding="utf-8")
    if text in t:
        return
    kopf = "## Neu, noch nicht eingeordnet"
    if kopf not in t:
        t = t.rstrip() + f"\n\n{kopf}\n\n"
    p.write_text(t.rstrip() + f"\n- {text}\n" if not t.endswith("\n\n") else t + f"- {text}\n",
                 encoding="utf-8")


def fehlende_nummern(dateien: list[str]) -> list[str]:
    stand = stand_daten.text(ROOT)
    nummern = set()
    for f in dateien:
        if (ROOT / f).exists():
            nummern |= set(re.findall(r"(?:NOR|L[A-Z]{2})[0-9]{5,}", (ROOT / f).read_text(encoding="utf-8")))
    return sorted(n for n in nummern if f'"{n}"' not in stand)


def grundrechte_hinweis(dateien: list[str]) -> None:
    """Nur ein Hinweis (ändert nichts, beeinflusst den Rückgabewert nicht): neue Dateien in den Grundrechte-Verzeichnissen,
    die die Karte `site/grundrechte.json` noch nicht kennt."""
    try:
        sys.path.insert(0, str(ROOT / "tools"))
        import grundrechte_karte
        fehlen = grundrechte_karte.unbekannte_dateien(dateien)
    except Exception as e:  # die Karte ist optional
        print("HINWEIS: Karte Grundrechte nicht geprüft:", e)
        return
    for f in fehlen:
        print(f"HINWEIS: {f} steht nicht in site/grundrechte.json (Karte Grundrechte; Zeile ergänzen, "
              "dann python3 tools/grundrechte_karte.py --pruefen)")


def _git(*args: str) -> str:
    import subprocess
    return subprocess.run(["git", *args], cwd=ROOT, capture_output=True, text=True, check=True).stdout


def _key(x: dict) -> str:
    return json.dumps(x, sort_keys=True, ensure_ascii=False)


def uebergabe_schreiben(ziel: str, basis: str) -> int:
    """Schreibt die Übergabe aus dem Unterschied der drei gemeinsamen Dateien (Arbeitsverzeichnis) zur Merge-Basis."""
    mb = _git("merge-base", "HEAD", basis).strip()
    alt_stand = stand_daten.laden_rev(mb, ROOT)
    neu_stand = stand_daten.laden(ROOT)
    def geaendert(feld: str) -> list[dict]:
        alt = {_key(x) for x in alt_stand.get(feld, [])}
        return [x for x in neu_stand.get(feld, []) if _key(x) not in alt]
    alt_imp = set(re.findall(r"^import (\S+)$", _git("show", f"{mb}:AustrianLawLean.lean"), re.M))
    neu_imp = re.findall(r"^import (\S+)$", (ROOT / "AustrianLawLean.lean").read_text(encoding="utf-8"), re.M)
    alt_md = set(_git("show", f"{mb}:site/module.md").splitlines())
    neu_md = [z for z in (ROOT / "site" / "module.md").read_text(encoding="utf-8").splitlines()
              if z.startswith("| [") and z not in alt_md]
    p = Path(ziel)
    vorher = json.loads(p.read_text(encoding="utf-8")) if p.exists() else {}
    u = {**vorher, "paket": vorher.get("paket", p.stem), "basis": mb[:12],
         "normen": geaendert("normen"), "judikatur": geaendert("judikatur"),
         "importe": [m.replace(".", "/") + ".lean" for m in neu_imp if m not in alt_imp], "readme": neu_md}
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(json.dumps(u, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"{ziel}: {len(u['normen'])} Normen, {len(u['judikatur'])} Judikatur, {len(u['importe'])} Importe, "
          f"{len(u['readme'])} Tabellenzeilen (Basis {mb[:12]})")
    return 0


def _stand_vom_treiber(ours: str, theirs: str, mb: str) -> bool:
    """Stammt `stand/` im Arbeitsverzeichnis aus einem Merge, dem man trauen kann? Ja, wenn der Merge-Treiber eingerichtet
    ist und jede Datei, die beide Seiten geändert haben, nachweislich der Treiber gemergt hat (Spur `merge_stand.json` im
    git-Verzeichnis, `tools/merge_stand.py`); Dateien, die nur eine Seite geändert hat, nimmt git ohne Merge. Sonst
    (Textmerge, etwa weil der Treiber erst nach dem Merge eingerichtet wurde) gilt die alte Regel: HEAD plus Übergaben,
    mit Warnung."""
    import subprocess

    def blob(rev: str, pfad: str) -> str:
        r = subprocess.run(["git", "rev-parse", "-q", "--verify", f"{rev}:{pfad}"], cwd=ROOT, capture_output=True, text=True)
        return r.stdout.strip() if r.returncode == 0 else ""

    eingerichtet = bool(subprocess.run(["git", "config", "--get", "merge.stand.driver"], cwd=ROOT, capture_output=True,
                                       text=True).stdout.strip())
    if not eingerichtet:
        return False
    beide = sorted(set(_git("diff", "--name-only", mb, ours, "--", STAND).split())
                   & set(_git("diff", "--name-only", mb, theirs, "--", STAND).split()))
    try:
        git_dir = ROOT / _git("rev-parse", "--git-dir").strip()   # absoluter Pfad bleibt absolut
        spur = json.loads((git_dir / "merge_stand.json").read_text(encoding="utf-8"))
    except (OSError, ValueError):
        spur = {}
    fremd = [f for f in beide
             if not (spur.get(f, {}).get("eigen") == blob(ours, f) and spur.get(f, {}).get("andere") == blob(theirs, f))]
    if not fremd:
        return True
    print(f"WARNUNG: {', '.join(fremd[:5])}{' …' if len(fremd) > 5 else ''} wurde(n) in diesem Merge nicht vom Merge-Treiber "
          "gemergt (Textmerge; vermutlich war er beim Merge noch nicht eingerichtet). Es gilt die alte Regel: Fassung von HEAD "
          "plus Übergaben; Änderungen der anderen Seite ohne Übergabe (etwa neue Hashes) gehen dabei verloren. Besser: "
          "`git merge --abort`, tools/git_einrichten.sh und neu mergen.")
    return False


def nach_merge() -> int:
    """Die drei gemeinsamen Teile (`stand/`, Importe, Modultabelle) aus der eigenen Fassung neu erzeugen und die Übergaben
    des gemergten Branches einpflegen.

    Während eines Merges (MERGE_HEAD vorhanden): eigene Fassung = HEAD. Nach einem Merge ohne Konflikt (HEAD ist ein
    Merge-Commit): eigene Fassung = HEAD^1, gemergt = HEAD^2; danach `git commit --amend --no-edit`."""
    import subprocess
    r = subprocess.run(["git", "rev-parse", "-q", "--verify", "MERGE_HEAD"], cwd=ROOT, capture_output=True, text=True)
    if r.returncode == 0:
        ours, theirs = "HEAD", r.stdout.strip()
    else:
        eltern = _git("rev-list", "--parents", "-n", "1", "HEAD").split()[1:]
        if len(eltern) != 2:
            print("kein Merge im Gang und HEAD ist kein Merge-Commit")
            return 2
        ours, theirs = eltern
    mb = _git("merge-base", ours, theirs).strip()
    behalten = set()

    def hat(rev: str, pfad: str) -> bool:
        return subprocess.run(["git", "cat-file", "-e", f"{rev}:{pfad}"], cwd=ROOT, capture_output=True).returncode == 0
    offen_alt = any(f == "stand.json" or f.startswith(STAND + "/") for f in _git("diff", "--name-only", "--diff-filter=U").split())
    if hat(theirs, "stand.json") and not hat(ours, "stand.json") and not offen_alt and not (ROOT / stand_daten.ALT).exists():
        print("stand.json des alten Zweigs ist schon aufgelöst (nachmergen und Handlösung): stand/ bleibt, wie es ist")
        behalten.add(STAND)
    elif hat(theirs, "stand.json") and not hat(ours, "stand.json"):
        # Zweig von vor der Aufteilung: seine Änderungen an stand.json je Eintrag auf stand/ anwenden (nicht verwerfen)
        print(f"{theirs[:10]} hat noch stand.json: Änderungen des Zweigs werden je Eintrag auf stand/ angewandt")
        if stand_daten.nachmergen_befehl(ROOT, theirs, mb, ours) != 0:
            print("Konflikte im Stand (siehe oben): von Hand lösen, `python3 tools/stand_daten.py ordnen`, "
                  "`git rm stand.json`, `git add stand`, dann `python3 tools/integrieren.py --nach-merge` noch einmal.")
            return 1
        behalten.add(STAND)
    elif _stand_vom_treiber(ours, theirs, mb):
        offen = [f for f in _git("diff", "--name-only", "--diff-filter=U").split() if f.startswith(STAND + "/")]
        if offen:
            print(f"{', '.join(offen)}: echte Konflikte aus dem Merge-Treiber (Marker in der Datei, Meldungen beim Merge): von "
                  "Hand lösen, `git add`, dann `python3 tools/integrieren.py --nach-merge` noch einmal. Nichts geändert.")
            return 1
        behalten.add(STAND)
    for f in DREI:
        if f in behalten:
            continue
        if f == STAND:   # das ganze Verzeichnis auf die eigene Fassung, auch hinzugekommene Dateien weg
            for x in (ROOT / STAND).glob("*.json"):
                x.unlink()
            _git("checkout", ours, "--", STAND)
        else:
            (ROOT / f).write_text(_git("show", f"{ours}:{f}"), encoding="utf-8")
    liste = [x for x in _git("diff", "--name-only", "--diff-filter=AM", mb, theirs, "--", "uebergaben/").split() if x.endswith(".json")]
    rc = 0
    for u in sorted(liste):
        print(f"== {u}")
        rc |= main([str(ROOT / u)])
    stand_daten.laden(ROOT)  # gültiges JSON
    _git("add", "-A", *DREI)
    neu = [f for f in DREI if f not in behalten]
    print(f"nach Merge: {len(liste)} Übergabe(n) eingepflegt, {', '.join(neu)} aus {ours} neu erzeugt und vorgemerkt"
          + ("; stand/ behalten (Treiber, nur eine Seite geändert oder alter Zweig nachgemergt)" if behalten else "")
          + ("" if ours == "HEAD" else "; jetzt `git commit --amend --no-edit`"))
    return rc


def main(argv: list[str]) -> int:
    global TROCKEN
    if not argv:
        print(__doc__)
        return 2
    if argv[0] in ("-h", "--help", "-help", "hilfe"):
        print(__doc__)
        return 0
    bekannt = {"--uebergabe-schreiben", "--basis", "--nach-merge", "--trocken", "--entfalten", "--eintraege"}
    falsch = [x for x in argv if x.startswith("-") and x not in bekannt]
    if falsch:
        print(f"unbekannte Option {falsch[0]} (Hilfe: python3 tools/integrieren.py --help)", file=sys.stderr)
        return 2
    if argv[0] == "--uebergabe-schreiben":
        basis = argv[argv.index("--basis") + 1] if "--basis" in argv else "main"
        return uebergabe_schreiben(argv[1], basis)
    if argv[0] == "--nach-merge":
        return nach_merge()
    if argv[0] == "--trocken":
        TROCKEN = True
        argv = argv[1:]
    if argv[:1] == ["--entfalten"]:
        return entfalten()
    if argv[:1] == ["--eintraege"]:
        return eintraege(argv[1:])
    roh = Path(argv[0]).read_text(encoding="utf-8")
    paket = json.loads(roh)
    dateien = sorted(set(re.findall(r"AustrianLawLean/[A-Za-z0-9_/]+\.lean", roh)) | set(argv[1:]))
    stand_mergen(paket)
    neu = importe(dateien)
    zeilen = readme(paket.get("readme", []))
    if not TROCKEN:
        plan(paket, dateien)
        befund(paket.get("befund", ""))
    print(f"{'(trocken) ' if TROCKEN else ''}{paket.get('paket') or 'AP ' + str(paket.get('ap'))}: "
          f"{len(paket.get('normen', []))} Normen, {len(paket.get('judikatur', []))} Judikatur-Einträge, "
          f"{len(neu)} neue Importe, {len(zeilen)} neue Tabellenzeilen")
    for m in neu:
        print("  import", m)
    fehlt = [n for n in fehlende_nummern(dateien)
             if not (TROCKEN and any(x.get("dokumentnummer") == n for x in paket.get("normen", [])))]
    for n in fehlt:
        print("FEHLT in stand/:", n)
    grundrechte_hinweis(dateien)
    return 1 if fehlt else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
