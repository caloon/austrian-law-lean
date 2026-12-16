#!/usr/bin/env python3
"""Offline-Tests für den Merge-Treiber `tools/merge_stand.py` (Dateien in `stand/` je Eintrag, nicht je Zeile).

Geprüft wird: disjunkte neue Einträge beider Seiten, beidseitig verschieden geänderter Eintrag (Konflikt mit Meldung und
Markern, Exit 1), Löschung gegen Änderung, feldweises Zusammenführen (`dateien`, `hash_stand`), mehrfach bezeichnete
Artikel (Schlüssel mit Dokumentnummer), Byte-Gleichheit bei einem Merge ohne Änderung an jeder echten Datei in `stand/`, und ein
echter `git merge` in einem Wegwerf-Repo nach `tools/git_einrichten.sh`, auch in einem Branch ohne `.gitattributes` und ohne
Treiber im Arbeitsverzeichnis (alter Paket-Branch). Dazu: hash/hash_art/hash_stand als Einheit, Umbenennung gegen
`dateien`, mehrere Konflikte, Rückfall auf den Textmerge (immer Exit 1), Einrichtung bei fremdem Treiber und bei
`info/attributes` ohne Zeilenumbruch. Aufruf: `python3 verify/test_merge_stand.py` (wenige Sekunden).
"""

from __future__ import annotations

import copy
import json
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))

import merge_stand  # noqa: E402


def norm(nr: str, nor: str, dateien: list[str], **mehr) -> dict:
    return {"kurz": "ABGB", "gesetzesnummer": "10001622", "art": "§", "nummer": nr, "dokumentnummer": nor,
            "hash": "sha256:" + "0" * 64, "hash_art": "norm-text-v1", "hash_stand": "2026-12-13", "dateien": dateien, **mehr}


BASIS = {
    "hinweis": "Abgleich mit dem RIS",
    "stand": "2026-12-09",
    "geprueft": "2026-12-09",
    "offen": [],
    "normen": [norm("1", "NOR10000001", ["AustrianLawLean/ABGB/A.lean"]),
               norm("2", "NOR10000002", ["AustrianLawLean/ABGB/A.lean"]),
               norm("3", "NOR10000003", ["AustrianLawLean/ABGB/B.lean"])],
    "judikatur": [{"norm": "ABGB §1", "gericht": "Justiz", "dateien": ["AustrianLawLean/ABGB/A.lean"], "gesichtet": []}],
    "abdeckung": [],
}


def text(d: dict) -> str:
    return merge_stand.formatieren(d)


def mergen(b: dict, o: dict, t: dict) -> tuple[str, list]:
    return merge_stand.mergen(text(b), text(o), text(t))


class MergeStandTest(unittest.TestCase):
    def test_disjunkte_neue_eintraege(self):
        o, t = copy.deepcopy(BASIS), copy.deepcopy(BASIS)
        o["normen"].append(norm("10", "NOR10000010", ["AustrianLawLean/ABGB/O.lean"]))
        o["judikatur"].append({"norm": "ABGB §10", "gericht": "Justiz", "dateien": ["AustrianLawLean/ABGB/O.lean"], "gesichtet": []})
        t["normen"].insert(1, norm("20", "NOR10000020", ["AustrianLawLean/ABGB/T.lean"]))
        t["normen"].append(norm("21", "NOR10000021", ["AustrianLawLean/ABGB/T.lean"]))
        erg, konflikte = mergen(BASIS, o, t)
        self.assertEqual(konflikte, [])
        d = json.loads(erg)
        self.assertEqual([n["nummer"] for n in d["normen"]], ["1", "20", "2", "3", "10", "21"])
        self.assertEqual([j["norm"] for j in d["judikatur"]], ["ABGB §1", "ABGB §10"])
        # beide Reihenfolgen: dieselben Einträge
        erg2, _ = mergen(BASIS, t, o)
        self.assertEqual(sorted(map(merge_stand._text, json.loads(erg2)["normen"])), sorted(map(merge_stand._text, d["normen"])))

    def test_umordnung_einer_seite(self):
        """Hat nur eine Seite bestehende Einträge umgeordnet, gilt deren Reihenfolge (wie beim Textmerge)."""
        o, t = copy.deepcopy(BASIS), copy.deepcopy(BASIS)
        o["normen"].append(norm("10", "NOR10000010", ["AustrianLawLean/ABGB/O.lean"]))
        t["normen"].insert(0, t["normen"].pop(2))           # § 3 nach vorn
        for b, x, y in ((BASIS, o, t), (BASIS, t, o)):
            erg, konflikte = mergen(b, x, y)
            self.assertEqual(konflikte, [])
            self.assertEqual([n["nummer"] for n in json.loads(erg)["normen"]], ["3", "1", "2", "10"])

    def test_beidseitig_geaendert_ist_konflikt(self):
        o, t = copy.deepcopy(BASIS), copy.deepcopy(BASIS)
        o["normen"][1]["hash"] = "sha256:" + "1" * 64
        t["normen"][1]["hash"] = "sha256:" + "2" * 64
        t["normen"][0]["dateien"].append("AustrianLawLean/ABGB/T.lean")   # daneben: konfliktfreie Änderung
        erg, konflikte = mergen(BASIS, o, t)
        self.assertEqual(len(konflikte), 1)
        self.assertIn("ABGB § 2 (NOR10000002)", konflikte[0].pfad)
        self.assertIn(".hash", konflikte[0].pfad)
        self.assertIn("<<<<<<< eigen", erg)
        self.assertIn('"hash": "sha256:' + "1" * 64 + '",', erg)
        self.assertIn('"hash": "sha256:' + "2" * 64 + '",', erg)
        with self.assertRaises(ValueError):
            json.loads(erg)

    def test_loeschung_gegen_aenderung(self):
        o, t = copy.deepcopy(BASIS), copy.deepcopy(BASIS)
        del o["normen"][2]                                   # eigen gelöscht
        t["normen"][2]["dateien"].append("AustrianLawLean/ABGB/T.lean")   # andere geändert
        erg, konflikte = mergen(BASIS, o, t)
        self.assertEqual(len(konflikte), 1)
        self.assertIn("eigen gelöscht", konflikte[0].pfad)
        # umgekehrt
        erg, konflikte = mergen(BASIS, t, o)
        self.assertEqual(len(konflikte), 1)
        self.assertIn("andere Seite gelöscht", konflikte[0].pfad)
        # Löschung gegen unverändert: gelöscht
        erg, konflikte = mergen(BASIS, o, copy.deepcopy(BASIS))
        self.assertEqual(konflikte, [])
        self.assertEqual([n["nummer"] for n in json.loads(erg)["normen"]], ["1", "2"])

    def test_feldweise(self):
        o, t = copy.deepcopy(BASIS), copy.deepcopy(BASIS)
        o["normen"][0]["dateien"].append("AustrianLawLean/Faelle/O.lean")
        o["normen"][0]["hash_stand"] = "2026-12-14"
        o["stand"] = "2026-12-10"
        t["normen"][0]["dateien"] = ["AustrianLawLean/ABGB/B.lean"]          # A.lean entfernt, B.lean neu
        t["normen"][0]["hash_stand"] = "2026-12-15"
        t["normen"][0]["notiz"] = "neu"
        t["stand"] = "2026-12-11"
        erg, konflikte = mergen(BASIS, o, t)
        self.assertEqual(konflikte, [])
        d = json.loads(erg)
        n = d["normen"][0]
        self.assertEqual(n["dateien"], ["AustrianLawLean/ABGB/B.lean", "AustrianLawLean/Faelle/O.lean"])
        self.assertEqual(n["hash_stand"], "2026-12-15")
        self.assertEqual(n["notiz"], "neu")
        self.assertEqual(d["stand"], "2026-12-11")
        # Feldreihenfolge wie bisher (neues Feld hinter seinem Vorgänger)
        self.assertEqual(list(n), ["kurz", "gesetzesnummer", "art", "nummer", "dokumentnummer", "hash", "hash_art",
                                   "hash_stand", "dateien", "notiz"])

    def test_kopffeld_indizes_bleibt_vorn(self):
        """Ein Merge, der `indizes` von der anderen Seite bringt, setzt es nicht hinter `abdeckung` (Issue #1122)."""
        datei = {"gesetzesnummer": "10001622", "normen": BASIS["normen"], "judikatur": [], "abdeckung": []}
        o, t = copy.deepcopy(datei), copy.deepcopy(datei)
        o["normen"][0]["dateien"] = ["AustrianLawLean/ABGB/O.lean"]
        t["indizes"] = ["20/01 Allgemeines bürgerliches Gesetzbuch (ABGB)"]          # nur die andere Seite hat es
        t["normen"][1]["dateien"] = ["AustrianLawLean/ABGB/T.lean"]
        for eigen, andere in ((o, t), (t, o)):
            erg, konflikte = mergen(datei, eigen, andere)
            self.assertEqual(konflikte, [])
            d = json.loads(erg)
            self.assertEqual(list(d)[:3], ["gesetzesnummer", "indizes", "normen"])
            self.assertEqual(d["indizes"], t["indizes"])
            self.assertEqual(erg, merge_stand.formatieren(d))
        # Landesrecht und beide Seiten mit indizes (eine ändert es): land, gesetzesnummer, indizes
        lr = {"land": "Wien", "gesetzesnummer": "20000001", "indizes": ["10 Bau"], "normen": [], "judikatur": [], "abdeckung": []}
        o, t = copy.deepcopy(lr), copy.deepcopy(lr)
        t["indizes"] = ["10 Bau", "10/10 Baurecht"]
        o["abdeckung"].append({"land": "Wien", "gesetzesnummer": "20000001"})
        erg, konflikte = mergen(lr, o, t)
        self.assertEqual(konflikte, [])
        d = json.loads(erg)
        self.assertEqual(list(d), ["land", "gesetzesnummer", "indizes", "normen", "judikatur", "abdeckung"])
        self.assertEqual(d["indizes"], ["10 Bau", "10/10 Baurecht"])
        # eine schon falsch (hinter abdeckung) stehende Seite wird beim Schreiben geradegerückt
        falsch = json.dumps({**{k: v for k, v in lr.items() if k != "indizes"}, "indizes": lr["indizes"]}, indent=2, ensure_ascii=False) + "\n"
        self.assertEqual(merge_stand.mergen(falsch, falsch, falsch), (text(lr), []))

    def test_beide_neu_gleiche_norm(self):
        o, t = copy.deepcopy(BASIS), copy.deepcopy(BASIS)
        o["normen"].append(norm("9", "NOR10000009", ["AustrianLawLean/ABGB/O.lean"]))
        t["normen"].append(norm("9", "NOR10000009", ["AustrianLawLean/ABGB/T.lean"]))
        erg, konflikte = mergen(BASIS, o, t)
        self.assertEqual(konflikte, [])
        d = json.loads(erg)
        self.assertEqual([n["dateien"] for n in d["normen"] if n["nummer"] == "9"],
                         [["AustrianLawLean/ABGB/O.lean", "AustrianLawLean/ABGB/T.lean"]])
        # verschiedene Dokumentnummer derselben Bezeichnung: Konflikt, nicht still eine Seite
        t["normen"][-1]["dokumentnummer"] = "NOR10000099"
        _, konflikte = mergen(BASIS, o, t)
        self.assertEqual(len(konflikte), 1)
        self.assertIn("dokumentnummer", konflikte[0].pfad)

    def test_mehrfach_bezeichnet(self):
        """ABGB „Art. 10“ zweimal (verschiedene Änderungsgesetze): Schlüssel mit Dokumentnummer, beide bleiben."""
        art = lambda nor, d: {**norm("10", nor, d), "art": "Art."}  # noqa: E731
        b = copy.deepcopy(BASIS)
        b["normen"].append(art("NOR12160107", ["AustrianLawLean/ABGB/U.lean"]))
        o, t = copy.deepcopy(b), copy.deepcopy(b)
        t["normen"].append(art("NOR12160200", ["AustrianLawLean/ABGB/U.lean"]))
        o["normen"][-1]["dateien"].append("AustrianLawLean/ABGB/V.lean")
        erg, konflikte = mergen(b, o, t)
        self.assertEqual(konflikte, [])
        d = json.loads(erg)
        arts = {n["dokumentnummer"]: n["dateien"] for n in d["normen"] if n["art"] == "Art."}
        self.assertEqual(arts, {"NOR12160107": ["AustrianLawLean/ABGB/U.lean", "AustrianLawLean/ABGB/V.lean"],
                                "NOR12160200": ["AustrianLawLean/ABGB/U.lean"]})

    def test_byte_gleich_echter_stand(self):
        for f in sorted((ROOT / "stand").glob("*.json")):
            roh = f.read_text(encoding="utf-8")
            self.assertEqual(merge_stand.formatieren(json.loads(roh)), roh, f"{f.name} nicht im Format der Werkzeuge")
            self.assertEqual(merge_stand.mergen(roh, roh, roh), (roh, []), f.name)
        # nur eine Seite geändert: Ergebnis ist bytegleich diese Seite
        roh = (ROOT / "stand" / "ABGB-10001622.json").read_text(encoding="utf-8")
        d = json.loads(roh)
        d["normen"][5]["dateien"] = d["normen"][5]["dateien"] + ["AustrianLawLean/Test/X.lean"]
        d["normen"].insert(10, {**d["normen"][10], "nummer": "9999z", "dokumentnummer": "NOR99999999"})
        geaendert = merge_stand.formatieren(d)
        self.assertEqual(merge_stand.mergen(roh, roh, geaendert), (geaendert, []))
        self.assertEqual(merge_stand.mergen(roh, geaendert, roh), (geaendert, []))

    def test_dateien_des_stands(self):
        """Kopf (nur Kopffelder), Gesetzesdatei (Kopf land/gesetzesnummer, ohne Kopffelder des Stands) und eine Datei, die
        beide Seiten neu angelegt haben (leere Basis, wie git bei add/add)."""
        kopf = {"hinweis": "h", "stand": "2026-12-09", "geprueft": "2026-12-09", "offen": []}
        o, t = {**kopf, "stand": "2026-12-10"}, {**kopf, "geprueft": "2026-12-11", "offen": ["x"]}
        erg, konflikte = merge_stand.mergen(text(kopf), text(o), text(t))
        self.assertEqual((json.loads(erg), konflikte), ({**kopf, "stand": "2026-12-10", "geprueft": "2026-12-11",
                                                         "offen": ["x"]}, []))
        gesetz = {"gesetzesnummer": "10001622", "normen": copy.deepcopy(BASIS["normen"])}
        o, t = copy.deepcopy(gesetz), copy.deepcopy(gesetz)
        o["normen"][0]["dateien"].append("AustrianLawLean/ABGB/O.lean")
        t["judikatur"] = [{"norm": "ABGB §1", "gericht": "Justiz", "dateien": [], "gesichtet": []}]
        erg, konflikte = merge_stand.mergen(text(gesetz), text(o), text(t))
        self.assertEqual(konflikte, [])
        self.assertEqual(list(json.loads(erg)), ["gesetzesnummer", "normen", "judikatur"])
        # beide Seiten legen dieselbe neue Gesetzesdatei an, mit verschiedenen Normen
        neu_o = {"gesetzesnummer": "10009999", "normen": [norm("1", "NOR19999991", ["AustrianLawLean/X/A.lean"])]}
        neu_t = {"gesetzesnummer": "10009999", "normen": [norm("2", "NOR19999992", ["AustrianLawLean/X/B.lean"])]}
        erg, konflikte = merge_stand.mergen("", text(neu_o), text(neu_t))
        self.assertEqual(konflikte, [])
        self.assertEqual([n["nummer"] for n in json.loads(erg)["normen"]], ["1", "2"])

    def treiber(self, b: str, o: str, t: str) -> tuple[subprocess.CompletedProcess, str]:
        """Ruft den Treiber wie git auf (Dateien %O %A %B, Pfad); gibt Ergebnis und neuen Inhalt von %A zurück."""
        with tempfile.TemporaryDirectory() as d:
            p = Path(d)
            for x, inhalt in zip("oab", (b, o, t)):
                (p / x).write_text(inhalt, encoding="utf-8")
            r = subprocess.run([sys.executable, str(ROOT / "tools" / "merge_stand.py"), *(str(p / x) for x in "oab"),
                                "stand.json"], capture_output=True, text=True, cwd=d)
            return r, (p / "a").read_text(encoding="utf-8")

    def test_hash_als_einheit(self):
        """hash, hash_art, hash_stand kommen gemeinsam von einer Seite, nie gemischt."""
        o, t = copy.deepcopy(BASIS), copy.deepcopy(BASIS)
        o["normen"][0].update(hash="sha256:" + "a" * 64, hash_stand="2026-12-14")   # eigen: neuer Hash
        t["normen"][0]["dateien"].append("AustrianLawLean/ABGB/T.lean")               # andere: nur dateien
        d = json.loads(mergen(BASIS, o, t)[0])["normen"][0]
        self.assertEqual((d["hash"], d["hash_stand"]), ("sha256:" + "a" * 64, "2026-12-14"))
        # derselbe Hash, verschiedene Prüftage: der spätere
        t["normen"][0].update(hash="sha256:" + "a" * 64, hash_stand="2026-12-16")
        erg, konflikte = mergen(BASIS, o, t)
        self.assertEqual(konflikte, [])
        self.assertEqual(json.loads(erg)["normen"][0]["hash_stand"], "2026-12-16")
        # Fall aus dem Review: eigen neuer Hash (14.), andere nur neu geprüft (16., alter Hash) → Konflikt, kein Mischen
        t = copy.deepcopy(BASIS)
        t["normen"][0]["hash_stand"] = "2026-12-16"
        erg, konflikte = mergen(BASIS, o, t)
        self.assertIn("(NOR10000001)].hash (hash/hash_art/hash_stand nur gemeinsam)", konflikte[0].pfad)
        self.assertEqual(len(konflikte), 2)   # hash und hash_stand, beide markiert
        self.assertEqual([k.nr for k in konflikte], [1, 2])
        self.assertEqual(erg.count("<<<<<<< eigen"), 2)
        # andere Seite ändert hash_art und hash gemeinsam, eigen nur hash_stand derselben alten Fassung → Konflikt
        o2, t2 = copy.deepcopy(BASIS), copy.deepcopy(BASIS)
        o2["normen"][0]["hash_stand"] = "2026-12-20"
        t2["normen"][0].update(hash="sha256:" + "b" * 64, hash_art="norm-text-v2", hash_stand="2026-12-15")
        self.assertTrue(mergen(BASIS, o2, t2)[1])

    def test_umbenennung_gegen_dateien(self):
        """Eine Seite ändert die Nummer (gleiche Dokumentnummer), die andere `dateien`: ein Eintrag, kein Konflikt."""
        o, t = copy.deepcopy(BASIS), copy.deepcopy(BASIS)
        o["normen"][1]["nummer"] = "2a"
        t["normen"][1]["dateien"].append("AustrianLawLean/ABGB/T.lean")
        for x, y in ((o, t), (t, o)):
            erg, konflikte = mergen(BASIS, x, y)
            self.assertEqual(konflikte, [])
            n = [e for e in json.loads(erg)["normen"] if e["dokumentnummer"] == "NOR10000002"]
            self.assertEqual(len(n), 1)
            self.assertEqual((n[0]["nummer"], n[0]["dateien"]),
                             ("2a", ["AustrianLawLean/ABGB/A.lean", "AustrianLawLean/ABGB/T.lean"]))
        # beide benennen verschieden um: Konflikt bei `nummer`
        t["normen"][1]["nummer"] = "2b"
        _, konflikte = mergen(BASIS, o, t)
        self.assertEqual(len(konflikte), 1)
        self.assertIn(".nummer", konflikte[0].pfad)

    def test_mehrere_konflikte_nummeriert(self):
        o, t = copy.deepcopy(BASIS), copy.deepcopy(BASIS)
        for i, (x, y) in enumerate((("1", "2"), ("3", "4"), ("5", "6"))):
            o["normen"][i]["notiz"], t["normen"][i]["notiz"] = x, y
        r, inhalt = self.treiber(text(BASIS), text(o), text(t))
        self.assertEqual(r.returncode, 1)
        for nr in (1, 2, 3):
            self.assertIn(f"KONFLIKT {nr}: normen[ABGB § {nr} ", r.stderr)
        self.assertEqual(inhalt.count("<<<<<<< eigen"), 3)
        self.assertEqual(inhalt.count(">>>>>>> andere"), 3)

    def test_ungueltiges_json_rueckfall_exit_1(self):
        # Marker in einer Eingabe (früherer Textmerge): Rückfall, Exit 1, Marker des Textmerges in %A
        o = copy.deepcopy(BASIS)
        o["normen"][0]["notiz"] = "eigen"
        t = copy.deepcopy(BASIS)
        t["normen"][0]["notiz"] = "andere"
        kaputt = text(o).replace('"hinweis"', '<<<<<<< alt\n"hinweis"', 1)
        r, inhalt = self.treiber(text(BASIS), kaputt, text(t))
        self.assertEqual(r.returncode, 1)
        self.assertIn("kein gültiges JSON", r.stderr)
        self.assertIn("<<<<<<< eigen", inhalt)
        # ungültiges JSON, Textmerge geht ohne Marker auf: trotzdem Exit 1 mit Meldung
        kaputt_b = text(BASIS).replace('"stand"', '"stand" "kaputt"', 1)
        o2 = kaputt_b.replace('"hinweis": "Abgleich mit dem RIS"', '"hinweis": "eigen"')
        r, inhalt = self.treiber(kaputt_b, o2, kaputt_b)
        self.assertEqual(r.returncode, 1)
        self.assertIn("ohne Marker auf, ist aber ungeprüft", r.stderr)
        self.assertEqual(inhalt, o2)

    def test_doppelter_schluessel_rueckfall_exit_1(self):
        """Gleiche Dokumentnummer zweimal in einer Fassung: Textmerge ohne Marker, aber Exit 1 (nie still)."""
        o = copy.deepcopy(BASIS)
        o["normen"].insert(0, copy.deepcopy(o["normen"][0]))
        t = copy.deepcopy(BASIS)
        t["normen"][2]["notiz"] = "andere"
        r, inhalt = self.treiber(text(BASIS), text(o), text(t))
        self.assertEqual(r.returncode, 1)
        self.assertIn("doppelt", r.stderr)
        self.assertNotIn("<<<<<<<", inhalt)
        self.assertIn('"notiz": "andere"', inhalt)

    def test_eintrag_kein_objekt_kein_traceback(self):
        o = copy.deepcopy(BASIS)
        o["normen"].append("x")
        r, _ = self.treiber(text(BASIS), text(o), text(BASIS).replace("2026-12-09", "2026-12-10", 1))
        self.assertEqual(r.returncode, 1)
        self.assertIn("kein Objekt", r.stderr)
        self.assertNotIn("Traceback", r.stderr)


def sh(cwd: Path, *args: str, ok: bool = True) -> subprocess.CompletedProcess:
    r = subprocess.run(list(args), cwd=cwd, capture_output=True, text=True)
    if ok and r.returncode != 0:
        raise AssertionError(f"{' '.join(args)}: {r.stdout}{r.stderr}")
    return r


DATEI = "stand/ABGB-10001622.json"   # eine Gesetzesdatei des Stands (Muster stand/*.json in .gitattributes)


class GitMergeTest(unittest.TestCase):
    """Echter `git merge` mit dem eingerichteten Treiber in einem Wegwerf-Repo (ändert dieses Repo nicht)."""

    def setUp(self):
        self.d = Path(tempfile.mkdtemp(prefix="merge-stand-"))
        self.repo = r = self.d / "repo"
        r.mkdir()
        sh(r, "git", "init", "-q", "-b", "main")
        sh(r, "git", "config", "user.email", "test@example.invalid")
        sh(r, "git", "config", "user.name", "Test")
        (r / "stand").mkdir()
        (r / DATEI).write_text(text(BASIS), encoding="utf-8")
        sh(r, "git", "add", "-A")
        sh(r, "git", "commit", "-q", "-m", "Basis ohne Treiber")
        sh(r, "git", "branch", "alt")   # alter Paket-Branch: weder .gitattributes noch tools/merge_stand.py
        (r / "tools").mkdir()
        for f in ("merge_stand.py", "git_einrichten.sh", "module_erzeugen.py"):
            shutil.copy(ROOT / "tools" / f, r / "tools" / f)
        shutil.copy(ROOT / ".gitattributes", r / ".gitattributes")
        sh(r, "git", "add", "-A")
        sh(r, "git", "commit", "-q", "-m", "Treiber")

    def tearDown(self):
        shutil.rmtree(self.d, ignore_errors=True)

    def aendern(self, zweig: str, start: str, f) -> None:
        sh(self.repo, "git", "checkout", "-q", "-B", zweig, start)
        d = json.loads((self.repo / DATEI).read_text(encoding="utf-8"))
        f(d)
        (self.repo / DATEI).write_text(text(d), encoding="utf-8")
        sh(self.repo, "git", "commit", "-q", "-am", zweig)

    def test_ohne_und_mit_einrichtung(self):
        r = self.repo
        self.assertEqual(sh(r, "sh", "tools/git_einrichten.sh", "--pruefen", ok=False).returncode, 1)
        # beide Seiten hängen eine Norm an: Textmerge gibt einen Konflikt
        self.aendern("a", "main", lambda d: d["normen"].append(norm("10", "NOR10000010", ["AustrianLawLean/ABGB/X.lean"])))
        self.aendern("b", "main", lambda d: d["normen"].append(norm("11", "NOR10000011", ["AustrianLawLean/ABGB/Y.lean"])))
        sh(r, "git", "checkout", "-q", "a")
        self.assertNotEqual(sh(r, "git", "merge", "-q", "--no-edit", "b", ok=False).returncode, 0, "ohne Treiber: Textkonflikt")
        sh(r, "git", "merge", "--abort")
        sh(r, "sh", "tools/git_einrichten.sh")
        sh(r, "sh", "tools/git_einrichten.sh")   # wiederholbar
        self.assertEqual(sh(r, "sh", "tools/git_einrichten.sh", "--pruefen", ok=False).returncode, 0)
        self.assertEqual(sh(r, "git", "merge", "-q", "--no-edit", "b", ok=False).returncode, 0, "mit Treiber konfliktfrei")
        d = json.loads((r / DATEI).read_text(encoding="utf-8"))
        self.assertEqual([n["nummer"] for n in d["normen"]], ["1", "2", "3", "10", "11"])

    def test_einrichten_zeilenumbruch_und_fremder_treiber(self):
        r = self.repo
        attr = r / ".git" / "info" / "attributes"
        attr.parent.mkdir(parents=True, exist_ok=True)
        attr.write_text("*.bin binary", encoding="utf-8")            # ohne Zeilenumbruch am Ende
        sh(r, "sh", "tools/git_einrichten.sh")
        self.assertEqual(attr.read_text(encoding="utf-8"), "*.bin binary\nstand/*.json merge=stand\n"
                         "AustrianLawLean.lean merge=erzeugt\nsite/module.md merge=erzeugt\n")
        self.assertEqual(sh(r, "git", "check-attr", "merge", "--", DATEI).stdout.strip(), f"{DATEI}: merge: stand")
        sh(r, "git", "config", "merge.stand.driver", "mein-treiber %O %A %B")
        e = sh(r, "sh", "tools/git_einrichten.sh", ok=False)
        self.assertEqual(e.returncode, 1)
        self.assertIn("--erzwingen", e.stderr)
        self.assertEqual(sh(r, "git", "config", "merge.stand.driver").stdout.strip(), "mein-treiber %O %A %B")
        sh(r, "sh", "tools/git_einrichten.sh", "--erzwingen")
        self.assertIn("merge_stand.py", sh(r, "git", "config", "merge.stand.driver").stdout)

    def test_alter_branch_und_konflikt(self):
        r = self.repo
        sh(r, "sh", "tools/git_einrichten.sh")
        self.aendern("main", "main", lambda d: d["normen"][1]["dateien"].append("AustrianLawLean/ABGB/X.lean"))
        # alter Branch ohne .gitattributes und ohne Treiber im Arbeitsverzeichnis, main hineinmergen (aus Unterverzeichnis)
        self.aendern("alt", "alt", lambda d: d["normen"][1]["dateien"].append("AustrianLawLean/ABGB/Y.lean"))
        (r / "unter").mkdir()
        self.assertEqual(sh(r / "unter", "git", "merge", "-q", "--no-edit", "main", ok=False).returncode, 0)
        d = json.loads((r / DATEI).read_text(encoding="utf-8"))
        self.assertEqual(d["normen"][1]["dateien"],
                         ["AustrianLawLean/ABGB/A.lean", "AustrianLawLean/ABGB/X.lean", "AustrianLawLean/ABGB/Y.lean"])
        # echter Konflikt: git meldet die Datei als nicht gemergt, Meldung nennt den Eintrag
        self.aendern("k1", "main", lambda d: d["normen"][0].update(hash="sha256:" + "1" * 64))
        self.aendern("k2", "main", lambda d: d["normen"][0].update(hash="sha256:" + "2" * 64))
        m = sh(r, "git", "merge", "--no-edit", "k1", ok=False)
        self.assertNotEqual(m.returncode, 0)
        self.assertIn("KONFLIKT 1: normen[ABGB § 1 (NOR10000001)].hash", m.stdout + m.stderr)
        self.assertEqual(sh(r, "git", "diff", "--name-only", "--diff-filter=U").stdout.split(), [DATEI])


if __name__ == "__main__":
    unittest.main()
