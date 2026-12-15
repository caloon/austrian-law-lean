#!/usr/bin/env python3
"""Test für die Übergabedateien (`tools/integrieren.py`): zwei Pakete in eigenen Branches, in beiden Reihenfolgen gemergt.

In einer Wegwerf-Kopie des Repos (git clone --shared nach /tmp, ändert das Repo nicht): Jedes Paket ändert
`stand.json`, `AustrianLawLean.lean` und `site/module.md` wie ein Agent und schreibt seine Übergabe mit
`--uebergabe-schreiben`. Der zweite Merge hat Konflikte in den drei Dateien; `--nach-merge` löst sie. Geprüft wird:
keine Konfliktmarker, gültiges JSON, beide Pakete vollständig, gleicher Inhalt unabhängig von der Reihenfolge (als
Mengen), zweites Einpflegen ändert nichts. Aufruf: `python3 verify/test_integrieren.py` (etwa 10 bis 30 Sekunden).
"""

from __future__ import annotations

import json
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
fehler = 0


def pruefe(b: bool, was: str) -> None:
    global fehler
    if not b:
        fehler += 1
        print("FEHLER:", was)


def sh(cwd: Path, *args: str, ok: bool = True) -> subprocess.CompletedProcess:
    r = subprocess.run(list(args), cwd=cwd, capture_output=True, text=True)
    if ok and r.returncode != 0:
        raise SystemExit(f"{' '.join(args)}: {r.stdout}{r.stderr}")
    return r


def paket(repo: Path, name: str, nor: str, modul: str, bestehend: str) -> None:
    sh(repo, "git", "checkout", "-q", "-b", name, "main")
    (repo / "AustrianLawLean" / "ABGB" / f"{modul}.lean").write_text(f"-- {nor}\n", encoding="utf-8")
    s = json.loads((repo / "stand.json").read_text(encoding="utf-8"))
    s["normen"].append({"kurz": "ABGB", "gesetzesnummer": "10001622", "art": "§", "nummer": name, "dokumentnummer": nor,
                        "hash": "sha256:" + "0" * 64, "hash_art": "norm-text-v1", "hash_stand": "2026-12-15",
                        "dateien": [f"AustrianLawLean/ABGB/{modul}.lean"]})
    for n in s["normen"]:  # bestehende Norm, die das Paket zusätzlich zitiert
        if n.get("dokumentnummer") == bestehend:
            n["dateien"] = sorted(set(n.get("dateien", [])) | {f"AustrianLawLean/ABGB/{modul}.lean"})
    s["stand"] = f"anders-{name}"  # Kopfdaten ändern sich beim Agenten auch; beim Merge gilt HEAD
    (repo / "stand.json").write_text(json.dumps(s, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    lean = repo / "AustrianLawLean.lean"
    lean.write_text(lean.read_text(encoding="utf-8") + f"import AustrianLawLean.ABGB.{modul}\n", encoding="utf-8")
    md = repo / "site" / "module.md"
    z = md.read_text(encoding="utf-8").splitlines()
    i = max(i for i, x in enumerate(z) if "(AustrianLawLean/ABGB/" in x) + 1
    z.insert(i, f"| [`ABGB/{modul}.lean`](AustrianLawLean/ABGB/{modul}.lean) | § {name} ABGB | `satz_{name}` |")
    md.write_text("\n".join(z) + "\n", encoding="utf-8")
    sh(repo, "python3", "tools/integrieren.py", "--uebergabe-schreiben", f"uebergaben/ABGB-{name}.json")
    sh(repo, "git", "add", "-A")
    sh(repo, "git", "commit", "-q", "-m", f"Paket {name}")


def zustand(repo: Path) -> tuple:
    s = json.loads((repo / "stand.json").read_text(encoding="utf-8"))
    imp = frozenset(x for x in (repo / "AustrianLawLean.lean").read_text(encoding="utf-8").splitlines() if x.startswith("import"))
    md = frozenset((repo / "site" / "module.md").read_text(encoding="utf-8").splitlines())
    normen = frozenset(json.dumps(n, sort_keys=True, ensure_ascii=False) for n in s["normen"])
    return normen, imp, md, s.get("stand")


def lauf(reihenfolge: list[str]) -> tuple:
    d = Path(tempfile.mkdtemp(prefix="integrieren-"))
    try:
        repo = d / "repo"
        sh(ROOT, "git", "clone", "-q", "--shared", "--no-checkout", str(ROOT), str(repo))
        sh(repo, "git", "checkout", "-q", "-b", "main", "HEAD")
        for f in ("tools/integrieren.py", "tools/grundrechte_karte.py"):
            shutil.copy(ROOT / f, repo / f)
        sh(repo, "git", "config", "user.email", "test@example.invalid")
        sh(repo, "git", "config", "user.name", "Test")
        sh(repo, "git", "commit", "-q", "-am", "Werkzeug", ok=False)
        paket(repo, "9001", "NOR99990001", "TestPaketA", "NOR40070099")
        paket(repo, "9002", "NOR99990002", "TestPaketB", "NOR40070099")
        sh(repo, "git", "checkout", "-q", "main")
        konflikte = 0
        for b in reihenfolge:
            r = sh(repo, "git", "merge", "--no-ff", "-q", "-m", f"Merge {b}", b, ok=False)
            if r.returncode != 0:
                konflikte += 1
            r = sh(repo, "python3", "tools/integrieren.py", "--nach-merge", ok=False)
            pruefe(r.returncode == 0, f"--nach-merge {b}: {r.stdout}{r.stderr}")
            pruefe(json.loads((repo / "stand.json").read_text(encoding="utf-8")) is not None, "stand.json gültig")
            offen = sh(repo, "git", "diff", "--name-only", "--diff-filter=U").stdout.split()
            pruefe(not offen, f"ungelöste Konflikte nach {b}: {offen}")
            if r.returncode == 0 and "--amend" in r.stdout:
                sh(repo, "git", "commit", "-q", "--amend", "--no-edit")
            else:
                sh(repo, "git", "commit", "-q", "--no-edit", "-m", f"Merge {b}", ok=False)
        for f in ("stand.json", "AustrianLawLean.lean", "site/module.md"):
            t = (repo / f).read_text(encoding="utf-8")
            pruefe("<<<<<<<" not in t and ">>>>>>>" not in t, f"Konfliktmarker in {f}")
        z = zustand(repo)
        s = json.loads((repo / "stand.json").read_text(encoding="utf-8"))
        nors = {n.get("dokumentnummer"): n for n in s["normen"]}
        pruefe("NOR99990001" in nors and "NOR99990002" in nors, "beide neuen Normen in stand.json")
        pruefe({"AustrianLawLean/ABGB/TestPaketA.lean", "AustrianLawLean/ABGB/TestPaketB.lean"}
               <= set(nors["NOR40070099"]["dateien"]), "bestehende Norm: dateien beider Pakete")
        pruefe(s.get("stand", "").startswith("anders") is False, "Kopfdaten aus HEAD")
        pruefe(sum("TestPaketA" in x for x in z[1]) == 1 and sum("TestPaketB" in x for x in z[1]) == 1, "Importe je einmal")
        pruefe(sum("TestPaketA.lean" in x for x in z[2]) == 1 and sum("TestPaketB.lean" in x for x in z[2]) == 1,
               "Tabellenzeilen je einmal")
        # idempotent
        vorher = zustand(repo)
        sh(repo, "python3", "tools/integrieren.py", "uebergaben/ABGB-9001.json")
        sh(repo, "python3", "tools/integrieren.py", "uebergaben/ABGB-9002.json")
        pruefe(zustand(repo) == vorher, "zweites Einpflegen ändert nichts")
        print(f"Reihenfolge {reihenfolge}: {konflikte} Merge(s) mit Git-Konflikt, gelöst mit --nach-merge")
        return z
    finally:
        shutil.rmtree(d, ignore_errors=True)


a = lauf(["9001", "9002"])
b = lauf(["9002", "9001"])
pruefe(a == b, "Ergebnis hängt von der Reihenfolge ab")
print("OK: integrieren" if fehler == 0 else f"{fehler} Fehler")
sys.exit(1 if fehler else 0)
