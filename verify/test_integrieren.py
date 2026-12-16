#!/usr/bin/env python3
"""Test für die Übergabedateien (`tools/integrieren.py`): zwei Pakete in eigenen Branches, in beiden Reihenfolgen gemergt.

In einer Wegwerf-Kopie des Repos (git clone --shared nach /tmp, ändert das Repo nicht): Jedes Paket ändert
den Stand (`stand/`), `AustrianLawLean.lean` und `site/module.md` wie ein Agent und schreibt seine Übergabe mit
`--uebergabe-schreiben`. Der zweite Merge hat Konflikte in den drei Dateien; `--nach-merge` löst sie. Geprüft wird:
keine Konfliktmarker, gültiges JSON, beide Pakete vollständig, gleicher Inhalt unabhängig von der Reihenfolge (als
Mengen), zweites Einpflegen ändert nichts; dazu ein Lauf mit Merge-Treiber für stand/*.json (`tools/git_einrichten.sh`),
der dieselben Einträge ergeben muss. Aufruf: `python3 verify/test_integrieren.py` (etwa 10 bis 30 Sekunden).
"""

from __future__ import annotations

import json
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import stand_daten  # noqa: E402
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


def paket(repo: Path, name: str, nor: str, modul: str, bestehend: str, treiber: bool = False) -> None:
    sh(repo, "git", "checkout", "-q", "-b", name, "main")
    (repo / "AustrianLawLean" / "ABGB" / f"{modul}.lean").write_text(f"-- {nor}\n", encoding="utf-8")
    s = stand_daten.laden(repo)
    s["normen"].append({"kurz": "ABGB", "gesetzesnummer": "10001622", "art": "§", "nummer": name, "dokumentnummer": nor,
                        "hash": "sha256:" + "0" * 64, "hash_art": "norm-text-v1", "hash_stand": "2026-12-15",
                        "dateien": [f"AustrianLawLean/ABGB/{modul}.lean"]})
    for n in s["normen"]:  # bestehende Norm, die das Paket zusätzlich zitiert
        if n.get("dokumentnummer") == bestehend:
            n["dateien"] = sorted(set(n.get("dateien", [])) | {f"AustrianLawLean/ABGB/{modul}.lean"})
    # Kopfdaten ändern sich beim Agenten auch; beim Merge gilt HEAD, mit Merge-Treiber das spätere Datum
    s["stand"] = f"2026-12-2{name[-1]}" if treiber else f"anders-{name}"
    stand_daten.speichern(s, repo)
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
    s = stand_daten.laden(repo)
    imp = frozenset(x for x in (repo / "AustrianLawLean.lean").read_text(encoding="utf-8").splitlines() if x.startswith("import"))
    md = frozenset((repo / "site" / "module.md").read_text(encoding="utf-8").splitlines())
    normen = frozenset(json.dumps(n, sort_keys=True, ensure_ascii=False) for n in s["normen"])
    return normen, imp, md, s.get("stand")


def klon(d: Path, treiber: bool) -> Path:
    """Wegwerf-Kopie des Repos mit den Werkzeugen aus dem Arbeitsverzeichnis, Branch `main`."""
    repo = d / "repo"
    sh(ROOT, "git", "clone", "-q", "--shared", "--no-checkout", str(ROOT), str(repo))
    sh(repo, "git", "checkout", "-q", "-b", "main", "HEAD")
    for f in ("tools/integrieren.py", "tools/grundrechte_karte.py", "tools/saetze.py", "tools/merge_stand.py",
              "tools/git_einrichten.sh", "tools/stand_daten.py", ".gitattributes"):
        shutil.copy(ROOT / f, repo / f)
    if (repo / "stand.json").exists():   # Stand wie im Arbeitsverzeichnis (je Gesetz), auch vor dem ersten Commit
        (repo / "stand.json").unlink()
        shutil.copytree(ROOT / "stand", repo / "stand")
    sh(repo, "git", "config", "user.email", "test@example.invalid")
    sh(repo, "git", "config", "user.name", "Test")
    sh(repo, "git", "add", "-A", "tools", ".gitattributes", "stand", "stand.json")
    sh(repo, "git", "commit", "-q", "-am", "Werkzeug", ok=False)
    if treiber:   # Merge-Treiber für stand/*.json: --nach-merge behält dessen Ergebnis
        sh(repo, "sh", "tools/git_einrichten.sh")
    return repo


def abgb(s: dict, i: int) -> dict:
    """Die i-te Norm des ABGB (dieselbe Datei wie die Pakete: so mergt wirklich der Treiber)."""
    return [n for n in s["normen"] if n.get("gesetzesnummer") == "10001622" and not n.get("land")][i]


def hash_setzen(repo: Path, zweig: str, i: int, zeichen: str) -> None:
    """Branch `zweig` von main: ändert nur Hash und Prüftag der i-ten ABGB-Norm (wie ris.py stand, ohne Übergabe)."""
    sh(repo, "git", "checkout", "-q", "-b", zweig, "main")
    s = stand_daten.laden(repo)
    abgb(s, i).update(hash="sha256:" + zeichen * 64, hash_stand="2026-12-30")
    stand_daten.speichern(s, repo)
    sh(repo, "git", "commit", "-q", "-am", zweig)


def treiber_faelle() -> None:
    """`--nach-merge` mit Merge-Treiber: (a) behält einen Hash der anderen Seite ohne Übergabe, (b) bricht bei einem
    Konflikt des Treibers ohne Änderung ab, (c) warnt nach einem Textmerge (Treiber beim Merge nicht aktiv) und nimmt
    dann die alte Regel (HEAD plus Übergaben)."""
    d = Path(tempfile.mkdtemp(prefix="integrieren-treiber-"))
    try:
        repo = klon(d, True)
        paket(repo, "9001", "NOR99990001", "TestPaketA", "NOR40070099", True)
        hash_setzen(repo, "hashA", 0, "a")
        # (a)
        sh(repo, "git", "checkout", "-q", "9001")
        sh(repo, "git", "merge", "-q", "--no-edit", "hashA")
        r = sh(repo, "python3", "tools/integrieren.py", "--nach-merge", ok=False)
        pruefe(r.returncode == 0 and "WARNUNG" not in r.stdout, f"(a) --nach-merge: {r.stdout}{r.stderr}")
        s = stand_daten.laden(repo)
        pruefe(abgb(s, 0)["hash"] == "sha256:" + "a" * 64, "(a) Hash der anderen Seite ohne Übergabe behalten")
        pruefe(any(n["dokumentnummer"] == "NOR99990001" for n in s["normen"]), "(a) eigene Norm da")
        sh(repo, "git", "commit", "-q", "--amend", "--no-edit")
        # (b) beide Seiten ändern denselben Hash verschieden
        hash_setzen(repo, "hashB", 1, "b")
        hash_setzen(repo, "hashC", 1, "c")
        r = sh(repo, "git", "merge", "-q", "--no-edit", "hashB", ok=False)   # auf hashC
        pruefe(r.returncode != 0 and "KONFLIKT" in r.stderr, f"(b) Konflikt beim Merge: {r.stderr[-300:]}")
        dateien = [*stand_daten.dateien(repo), repo / "AustrianLawLean.lean", repo / "site" / "module.md"]
        vorher = {f: f.read_bytes() for f in dateien}
        r = sh(repo, "python3", "tools/integrieren.py", "--nach-merge", ok=False)
        pruefe(r.returncode == 1 and "echte Konflikte" in r.stdout, f"(b) --nach-merge bricht ab: {r.stdout}{r.stderr}")
        pruefe(all(f.read_bytes() == v for f, v in vorher.items()) and len(stand_daten.dateien(repo)) == len(dateien) - 2,
               "(b) --nach-merge hat nichts geändert")
        pruefe(sh(repo, "git", "diff", "--name-only", "--diff-filter=U").stdout.split() == ["stand/ABGB-10001622.json"],
               "(b) die Datei des ABGB bleibt als Konflikt")
        sh(repo, "git", "merge", "--abort")
        # (c) Textmerge (Attribut für diesen Merge abgeschaltet), danach --nach-merge mit eingerichtetem Treiber
        paket(repo, "9002", "NOR99990002", "TestPaketB", "NOR40070099", True)
        hash_setzen(repo, "hashD", 2, "d")
        attr = Path(sh(repo, "git", "rev-parse", "--git-common-dir").stdout.strip())
        attr = (attr if attr.is_absolute() else repo / attr) / "info" / "attributes"
        alt = attr.read_text(encoding="utf-8")
        attr.write_text("stand/*.json merge=text\n", encoding="utf-8")
        sh(repo, "git", "checkout", "-q", "9002")
        r = sh(repo, "git", "merge", "-q", "--no-edit", "hashD", ok=False)
        attr.write_text(alt, encoding="utf-8")
        pruefe(r.returncode == 0, f"(c) Textmerge sollte aufgehen: {r.stdout}{r.stderr}")
        r = sh(repo, "python3", "tools/integrieren.py", "--nach-merge", ok=False)
        pruefe(r.returncode == 0 and "WARNUNG" in r.stdout, f"(c) Warnung nach Textmerge: {r.stdout}{r.stderr}")
        s = stand_daten.laden(repo)
        pruefe(abgb(s, 2)["hash"] != "sha256:" + "d" * 64, "(c) alte Regel: Fassung von HEAD plus Übergaben")
        print("Merge-Treiber und --nach-merge: Hash ohne Übergabe behalten, Abbruch bei Konflikt, Warnung nach Textmerge")
    finally:
        shutil.rmtree(d, ignore_errors=True)


def lauf(reihenfolge: list[str], treiber: bool = False) -> tuple:
    d = Path(tempfile.mkdtemp(prefix="integrieren-"))
    try:
        repo = klon(d, treiber)
        paket(repo, "9001", "NOR99990001", "TestPaketA", "NOR40070099", treiber)
        paket(repo, "9002", "NOR99990002", "TestPaketB", "NOR40070099", treiber)
        sh(repo, "git", "checkout", "-q", "main")
        konflikte = 0
        for b in reihenfolge:
            r = sh(repo, "git", "merge", "--no-ff", "-q", "-m", f"Merge {b}", b, ok=False)
            if r.returncode != 0:
                konflikte += 1
            r = sh(repo, "python3", "tools/integrieren.py", "--nach-merge", ok=False)
            pruefe(r.returncode == 0, f"--nach-merge {b}: {r.stdout}{r.stderr}")
            pruefe(stand_daten.laden(repo) is not None, "Stand gültig")
            offen = sh(repo, "git", "diff", "--name-only", "--diff-filter=U").stdout.split()
            pruefe(not offen, f"ungelöste Konflikte nach {b}: {offen}")
            if r.returncode == 0 and "--amend" in r.stdout:
                sh(repo, "git", "commit", "-q", "--amend", "--no-edit")
            else:
                sh(repo, "git", "commit", "-q", "--no-edit", "-m", f"Merge {b}", ok=False)
        for f in [*stand_daten.dateien(repo), repo / "AustrianLawLean.lean", repo / "site" / "module.md"]:
            t = f.read_text(encoding="utf-8")
            pruefe("<<<<<<<" not in t and ">>>>>>>" not in t, f"Konfliktmarker in {f}")
        z = zustand(repo)
        s = stand_daten.laden(repo)
        nors = {n.get("dokumentnummer"): n for n in s["normen"]}
        pruefe("NOR99990001" in nors and "NOR99990002" in nors, "beide neuen Normen im Stand")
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
        print(f"Reihenfolge {reihenfolge}{' mit Merge-Treiber' if treiber else ''}: {konflikte} Merge(s) mit Git-Konflikt, "
              "gelöst mit --nach-merge")
        return z
    finally:
        shutil.rmtree(d, ignore_errors=True)


def gleich_bezeichnet() -> None:
    """Paket 28: ABGB „Art. 10“ gibt es zweimal (BGBl. Nr. 566/1983 und 136/1983). Eine Übergabe mit dem zweiten darf ihn
    nicht als ältere Fassung des ersten falten; ein früher so gefalteter Eintrag wird wieder eigenständig."""
    sys.path.insert(0, str(ROOT / "tools"))
    import integrieren
    import saetze
    fix = ROOT / "verify" / "fixtures" / "stellen"
    alt_cache, alt_root = saetze.cache_verzeichnisse, integrieren.ROOT
    saetze.cache_verzeichnisse = lambda: [fix]   # Gesamtfassungs-Ausschnitt mit Art. 10 zweimal
    saetze._GF_INDEX.clear()
    d = Path(tempfile.mkdtemp(prefix="integrieren-art-"))
    try:
        integrieren.ROOT = d
        (d / "AustrianLawLean" / "ABGB").mkdir(parents=True)
        (d / "AustrianLawLean" / "ABGB" / "Uebergang1983.lean").write_text("-- NOR12160107\n", encoding="utf-8")
        e = lambda nor, **k: {"kurz": "ABGB", "gesetzesnummer": "10001622", "art": "Art.", "nummer": "10",  # noqa: E731
                              "dokumentnummer": nor, **k}
        # gefaltet wie in Paket 28 (vor der Korrektur): NOR12160107 als „historisch“ zu NOR12160106
        s = {"normen": [e("NOR12160106", dateien=["AustrianLawLean/ABGB/Uebergang1983.lean"], historisch=["NOR12160107"])]}
        (d / "stand.json").write_text(json.dumps(s), encoding="utf-8")
        integrieren.entfalten()
        n = json.loads((d / "stand.json").read_text(encoding="utf-8"))["normen"]
        pruefe(sorted(x["dokumentnummer"] for x in n) == ["NOR12160106", "NOR12160107"] and "historisch" not in n[0],
               f"--entfalten: {n}")
        pruefe(n[1].get("dateien") == ["AustrianLawLean/ABGB/Uebergang1983.lean"], f"--entfalten Dateien: {n[1]}")
        # Übergabe mit beiden Artikeln in ein stand.json, das nur den ersten kennt: kein Falten
        (d / "stand.json").write_text(json.dumps({"normen": [e("NOR12160106", dateien=["a.lean"])]}), encoding="utf-8")
        integrieren.stand_mergen({"normen": [e("NOR12160107", dateien=["b.lean"], hash="sha256:" + "1" * 64)]})
        n = json.loads((d / "stand.json").read_text(encoding="utf-8"))["normen"]
        pruefe(len(n) == 2 and n[0]["dateien"] == ["a.lean"] and "hash" not in n[0] and n[1]["dateien"] == ["b.lean"],
               f"Übergabe faltet nicht: {n}")
        # gleiche Bezeichnung, aber eindeutig im Gesetz (Art. 10 § 1): neue Dokumentnummer ist eine neue Fassung
        (d / "stand.json").write_text(json.dumps({"normen": [{**e("NOR40000001"), "art": "Art. 10 §", "nummer": "1"}]}),
                                      encoding="utf-8")
        integrieren.stand_mergen({"normen": [{**e("NOR40079126", dateien=["c.lean"]), "art": "Art. 10 §", "nummer": "1"}]})
        n = json.loads((d / "stand.json").read_text(encoding="utf-8"))["normen"]
        pruefe(len(n) == 1 and n[0]["dateien"] == ["c.lean"], f"eindeutige Bezeichnung wird weiter zusammengeführt: {n}")
        # --eintraege: Einträge aus der Fassung-Zeile anlegen (Rückmeldung StGB: --hash-nachtragen legt keine an)
        (d / "stand.json").write_text(json.dumps({"normen": [{"kurz": "StGB", "gesetzesnummer": "10002296", "art": "§",
                                                              "nummer": "43", "dokumentnummer": "NOR40217845"}]}),
                                      encoding="utf-8")
        (d / "AustrianLawLean" / "StGB").mkdir()
        (d / "AustrianLawLean" / "StGB" / "Weisungen.lean").write_text(
            "/-!\n# W\n\nFassung: RIS, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 43 (`NOR40217845`), § 51 (`NOR40250135`),"
            "\n§ 52a (`NOR40235980`).\n\n-/\n", encoding="utf-8")
        integrieren.eintraege(["AustrianLawLean/StGB/Weisungen.lean"])
        integrieren.eintraege(["AustrianLawLean/StGB/Weisungen.lean"])   # idempotent
        n = json.loads((d / "stand.json").read_text(encoding="utf-8"))["normen"]
        pruefe([(x["nummer"], x["dokumentnummer"], x.get("dateien")) for x in n]
               == [("43", "NOR40217845", ["AustrianLawLean/StGB/Weisungen.lean"]),
                   ("51", "NOR40250135", ["AustrianLawLean/StGB/Weisungen.lean"]),
                   ("52a", "NOR40235980", ["AustrianLawLean/StGB/Weisungen.lean"])], f"--eintraege: {n}")
    finally:
        integrieren.ROOT, saetze.cache_verzeichnisse = alt_root, alt_cache
        saetze._GF_INDEX.clear()
        shutil.rmtree(d, ignore_errors=True)
    for arg in ("--help", "-h"):
        r = subprocess.run([sys.executable, str(ROOT / "tools" / "integrieren.py"), arg], capture_output=True, text=True)
        pruefe(r.returncode == 0 and "Traceback" not in r.stderr and "--nach-merge" in r.stdout, f"{arg}: {r.stderr[-300:]}")
    r = subprocess.run([sys.executable, str(ROOT / "tools" / "integrieren.py"), "--gibtsnicht"], capture_output=True, text=True)
    pruefe(r.returncode == 2 and "Traceback" not in r.stderr, f"unbekannte Option: {r.returncode} {r.stderr[-300:]}")


gleich_bezeichnet()

a = lauf(["9001", "9002"])
b = lauf(["9002", "9001"])
pruefe(a == b, "Ergebnis hängt von der Reihenfolge ab")
c = lauf(["9001", "9002"], treiber=True)
treiber_faelle()
pruefe(c[0] == a[0], "mit Merge-Treiber: andere Einträge im Stand als ohne")
print("OK: integrieren" if fehler == 0 else f"{fehler} Fehler")
sys.exit(1 if fehler else 0)
