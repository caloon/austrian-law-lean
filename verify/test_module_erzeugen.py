#!/usr/bin/env python3
"""Tests für tools/module_erzeugen.py (AustrianLawLean.lean und site/module.md aus den Modulen), offline.

* Inhalt wie vor der Umstellung: Jede Zeile der von Hand gepflegten `site/module.md` (Fassung vor dem Commit, der
  `site/module-text.md` angelegt hat) steht unverändert in der erzeugten Tabelle, solange ihr Modul seither nicht geändert
  wurde; der Fließtext ist derselbe, solange `site/module-text.md` unverändert ist. Gewollt anders ist nur die
  Reihenfolge (alphabetisch).
* Kopfzeile: Rundweg (Kurzform und ganze Zeile), Einfügen unter dem Modulkopf, zwei Zeilen und falscher Link sind Fehler.
* `--pruefen` findet eine veraltete Tabelle und einen fehlenden Import.
* Merge-Treiber: Importe als Menge, Tabellenzeilen je Datei, Fließtext; Konflikt bei beidseitig verschiedener Zeile und
  bei einer von Hand gepflegten Tabelle auf einer Seite (eigene oder andere), ohne eine Zeile zu verlieren.
* `nachziehen` (Branch von vor der Umstellung): neue Zeile, geänderte Zeile, geänderter Fließtext; eine auf beiden Seiten
  verschieden geänderte Zeile ist ein Konflikt und bleibt wie bei uns.
"""
import collections
import contextlib
import io
import re
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import module_erzeugen as me  # noqa: E402


def git(*a: str, cwd: Path = ROOT) -> subprocess.CompletedProcess:
    return subprocess.run(["git", *a], cwd=cwd, capture_output=True, text=True)


class InhaltWieVorher(unittest.TestCase):
    def test_zeilen_und_text(self):
        r = git("log", "--diff-filter=A", "--format=%H", "--", me.TEXT)
        umstellung = r.stdout.split()[-1] if r.returncode == 0 and r.stdout.split() else None
        alt_rev = f"{umstellung}^" if umstellung else "HEAD"
        alt = git("show", f"{alt_rev}:{me.TABELLE}").stdout
        if not alt or me.KOPF_MD.splitlines()[0] in alt:
            self.skipTest("keine von Hand gepflegte site/module.md in der Geschichte")
        seither = set(git("diff", "--name-only", umstellung, "--").stdout.split()) if umstellung else set()
        neu = set((ROOT / me.TABELLE).read_text(encoding="utf-8").splitlines())
        fehlen = []
        for z in (x for x in alt.splitlines() if x.startswith("| [")):
            traeger = re.match(r"^\| \[`[^`]+`\]\((AustrianLawLean/[^)]*)\)", z).group(1)
            if traeger in seither or not (ROOT / traeger).exists():
                continue   # Modul seither geändert oder entfernt
            if z not in neu and not any(f.startswith(traeger.rstrip("/") + "/") for f in seither):
                fehlen.append(z[:120])
        self.assertEqual(fehlen, [], "Zeilen der alten Tabelle fehlen in der erzeugten")
        if me.TEXT not in seither:
            self.assertEqual(me._rest(alt), me._rest((ROOT / me.TABELLE).read_text(encoding="utf-8")))


class Kopfzeile(unittest.TestCase):
    def setUp(self):
        self.w = Path(tempfile.mkdtemp())
        (self.w / "AustrianLawLean" / "ABGB").mkdir(parents=True)
        (self.w / "site").mkdir()
        (self.w / me.TEXT).write_text("Ein Absatz.\n", encoding="utf-8")
        self.a = self.w / "AustrianLawLean" / "ABGB" / "A.lean"
        self.a.write_text("import AustrianLawLean.ABGB.B\n\n/-!\n# A\n\nText -/\n\ndef x := 1\n", encoding="utf-8")
        (self.w / "AustrianLawLean" / "ABGB" / "B.lean").write_text("def y := 2\n", encoding="utf-8")

    def tearDown(self):
        shutil.rmtree(self.w)

    def test_rundweg_und_einfuegen(self):
        z = "| [`ABGB/A.lean`](AustrianLawLean/ABGB/A.lean) | § 1 ABGB | `x` |"
        neu, meld = me.uebernehmen([z], self.w)
        self.assertEqual((neu, meld), (["AustrianLawLean/ABGB/A.lean"], []))
        t = self.a.read_text(encoding="utf-8")
        self.assertIn("Text -/\n\n-- Modultabelle: § 1 ABGB | `x`\n\ndef x", t)
        roh = "| [`ABGB/`](AustrianLawLean/ABGB) | alles | `y` |"
        me.uebernehmen([roh], self.w)
        self.assertIn("-- Modultabelle-Zeile: " + roh, (self.w / "AustrianLawLean/ABGB/B.lean").read_text(encoding="utf-8"))
        me.schreiben(self.w)
        md = (self.w / me.TABELLE).read_text(encoding="utf-8")
        self.assertEqual([x for x in md.splitlines() if x.startswith("| [")], [roh, z])   # nach dem ersten Link
        self.assertTrue(md.endswith("\nEin Absatz.\n"))
        self.assertEqual(me.pruefen(self.w), [])
        lean = (self.w / me.WURZEL).read_text(encoding="utf-8")
        self.assertEqual(re.findall(r"^import (\S+)$", lean, re.M), ["AustrianLawLean.ABGB.A", "AustrianLawLean.ABGB.B"])

    def test_fehler(self):
        self.a.write_text(self.a.read_text(encoding="utf-8") + "-- Modultabelle: a | b\n-- Modultabelle: c | d\n",
                          encoding="utf-8")
        self.assertTrue(any("mehr als eine Zeile" in f for f in me.pruefen(self.w)))
        self.a.write_text("-- Modultabelle-Zeile: | [`X.lean`](AustrianLawLean/X.lean) | a | b |\n", encoding="utf-8")
        self.assertTrue(any("Link auf die Datei" in f for f in me.pruefen(self.w)))
        self.a.write_text("-- Modultabelle-Zeile: | [`ABGB/A.lean`](AustrianLawLean/ABGB/A.lean) | a | b | c |\n",
                          encoding="utf-8")
        self.assertTrue(any("genau drei Spalten" in f for f in me.pruefen(self.w)))
        self.a.write_text("def x := 1\n  -- Modultabelle: a | b\n", encoding="utf-8")
        self.assertTrue(any("eingerückt" in f for f in me.pruefen(self.w)))
        self.a.write_text("-- Modultabelle: ZUORDNEN | b\n", encoding="utf-8")
        self.assertTrue(any("ZUORDNEN" in f for f in me.pruefen(self.w)))

    def test_pruefen_veraltet(self):
        me.schreiben(self.w)
        self.a.write_text(self.a.read_text(encoding="utf-8") + "-- Modultabelle: neu | `x`\n", encoding="utf-8")
        self.assertTrue(any("site/module.md entspricht nicht" in f for f in me.pruefen(self.w)))
        me.schreiben(self.w)
        (self.w / "AustrianLawLean" / "ABGB" / "C.lean").write_text("def z := 3\n", encoding="utf-8")
        self.assertTrue(any("AustrianLawLean.lean entspricht nicht" in f for f in me.pruefen(self.w)))


class Treiber(unittest.TestCase):
    def mergen(self, name, o, a, b):
        with tempfile.TemporaryDirectory() as d:
            pf = [Path(d) / n for n in ("o", "a", "b")]
            for p, t in zip(pf, (o, a, b)):
                p.write_text(t, encoding="utf-8")
            rc = me.treiber(*map(str, pf), name)
            return rc, pf[1].read_text(encoding="utf-8")

    def test_importe(self):
        o = me.KOPF_LEAN + "import A.X\nimport A.Y\n"
        rc, erg = self.mergen("AustrianLawLean.lean", o, o + "import A.Z\n", "import A.W\nimport A.X\n")
        self.assertEqual(rc, 0)
        self.assertEqual(erg, me.KOPF_LEAN + "import A.W\nimport A.X\nimport A.Z\n")   # Y auf einer Seite entfernt

    def test_tabelle(self):
        def md(zeilen, text="Text.\n"):
            return me.KOPF_MD + "\n" + me.TABELLENKOPF + "".join(z + "\n" for z in zeilen) + "\n" + text
        z = lambda n, s: f"| [`ABGB/{n}.lean`](AustrianLawLean/ABGB/{n}.lean) | {s} | `x` |"  # noqa: E731
        o = md([z("A", "a"), z("B", "b")])
        rc, erg = self.mergen("site/module.md", o, md([z("A", "a2"), z("B", "b"), z("C", "c")]),
                              md([z("A", "a"), z("B", "b"), z("D", "d")], "Text.\nMehr.\n"))
        self.assertEqual(rc, 0)
        self.assertEqual(erg, md([z("A", "a2"), z("B", "b"), z("C", "c"), z("D", "d")], "Text.\nMehr.\n"))
        rc, erg = self.mergen("site/module.md", o, md([z("A", "x"), z("B", "b")]), md([z("A", "y"), z("B", "b")]))
        self.assertEqual(rc, 1)

    def test_alte_seite(self):
        """Eine Seite pflegt die Tabelle noch von Hand (Branch von vor der Erzeugung), in beiden Richtungen: Konflikt mit
        Hinweis auf --nach-merge, keine Zeile geht verloren (PR #1110: Zeile eines Moduls ohne Kopfzeile still weg)."""
        def md(zeilen, text="Text.\n"):
            return me.KOPF_MD + "\n" + me.TABELLENKOPF + "".join(z + "\n" for z in zeilen) + "\n" + text
        def hand(zeilen):   # noqa: E306
            return "Einleitung.\n\n" + me.TABELLENKOPF + "".join(z + "\n" for z in zeilen) + "\nText.\n"
        z = lambda n, s: f"| [`ABGB/{n}.lean`](AustrianLawLean/ABGB/{n}.lean) | {s} | `x` |"  # noqa: E731
        o = hand([z("A", "a")])
        for a, b, seite in ((hand([z("A", "a"), z("Alt", "alt")]), md([z("A", "a"), z("Neu", "n")]), "eigene"),
                            (md([z("A", "a"), z("Neu", "n")]), hand([z("A", "a"), z("Alt", "alt")]), "andere")):
            with self.subTest(seite=seite):
                fehler = io.StringIO()
                with contextlib.redirect_stderr(fehler):
                    rc, erg = self.mergen("site/module.md", o, a, b)
                self.assertEqual(rc, 1)
                self.assertIn(f"die {seite} Seite ist eine von Hand gepflegte Tabelle", fehler.getvalue())
                self.assertIn("--nach-merge", fehler.getvalue())
                self.assertIn(z("Alt", "alt"), erg)
                self.assertIn(z("Neu", "n"), erg)
        rc, _ = self.mergen("site/module.md", md([z("A", "a")]), md([z("A", "a"), z("B", "b")]), md([z("A", "a2")]))
        self.assertEqual(rc, 0)   # beide Seiten erzeugt: kein Konflikt


class GleicheReihenfolge(unittest.TestCase):
    """Treiber und Erzeuger ordnen gleich, auch eine Verzeichniszeile: zwei Branches mit je neuen Modulen, gemergt vom
    Treiber, ergeben genau die erzeugte Tabelle."""

    def test_treiber_wie_erzeuger(self):
        with tempfile.TemporaryDirectory() as d:
            w = Path(d)
            (w / "AustrianLawLean" / "Grundlagen").mkdir(parents=True)
            (w / "site").mkdir()
            g = w / "AustrianLawLean" / "Grundlagen"
            (g / "Bundesland.lean").write_text("-- Modultabelle-Zeile: | [`Grundlagen/`](AustrianLawLean/Grundlagen) | alles | `x` |\n",
                                               encoding="utf-8")
            (g / "Abgaben.lean").write_text("-- Modultabelle: a | `a`\n", encoding="utf-8")
            me.schreiben(w)
            basis = {n: (w / n).read_text(encoding="utf-8") for n in (me.WURZEL, me.TABELLE)}
            (g / "Aaa.lean").write_text("-- Modultabelle: neu1 | `n1`\n", encoding="utf-8")
            me.schreiben(w)
            eins = {n: (w / n).read_text(encoding="utf-8") for n in (me.WURZEL, me.TABELLE)}
            (g / "Aaa.lean").unlink()
            (g / "Zzz.lean").write_text("-- Modultabelle: neu2 | `n2`\n", encoding="utf-8")
            me.schreiben(w)
            zwei = {n: (w / n).read_text(encoding="utf-8") for n in (me.WURZEL, me.TABELLE)}
            (g / "Aaa.lean").write_text("-- Modultabelle: neu1 | `n1`\n", encoding="utf-8")
            for n in (me.WURZEL, me.TABELLE):
                with tempfile.TemporaryDirectory() as d2:
                    pf = [Path(d2) / x for x in ("o", "a", "b")]
                    for p_, x in zip(pf, (basis[n], eins[n], zwei[n])):
                        p_.write_text(x, encoding="utf-8")
                    self.assertEqual(me.treiber(*map(str, pf), n), 0)
                    (w / n).write_text(pf[1].read_text(encoding="utf-8"), encoding="utf-8")
            self.assertEqual(me.pruefen(w), [])


class Nachziehen(unittest.TestCase):
    """Ein Branch von vor der Umstellung (Tabelle von Hand) wird in den umgestellten Stand gemergt."""

    def test_alter_branch(self):
        with tempfile.TemporaryDirectory() as d:
            w = Path(d)
            (w / "AustrianLawLean" / "ABGB").mkdir(parents=True)
            (w / "site").mkdir()
            z = lambda n, s: f"| [`ABGB/{n}.lean`](AustrianLawLean/ABGB/{n}.lean) | {s} | `x` |"  # noqa: E731
            alt = lambda zeilen, text: "<!-- alt -->\n\n" + me.TABELLENKOPF + "".join(x + "\n" for x in zeilen) + "\n" + text  # noqa: E731
            (w / "basis.md").write_text(alt([z("A", "a"), z("B", "b"), z("C", "c")], "Text.\n"), encoding="utf-8")
            (w / "zweig.md").write_text(alt([z("A", "a2"), z("B", "b-zweig"), z("C", "c"), z("N", "neu")], "Text.\nZweig.\n"),
                                        encoding="utf-8")
            for n in "ABCN":
                (w / "AustrianLawLean" / "ABGB" / f"{n}.lean").write_text(f"/-!\n# {n}\n-/\n", encoding="utf-8")
            me.uebernehmen([z("A", "a"), z("B", "b-main"), z("C", "c")], w)   # main: umgestellt, B selbst geändert
            (w / me.TEXT).write_text("Vorwort.\n\nText.\n", encoding="utf-8")
            geaendert, konflikte = me.nachziehen(str(w / "basis.md"), str(w / "zweig.md"), w)
            kopf = lambda n: me.zeile_aus_kopf(f"AustrianLawLean/ABGB/{n}.lean",  # noqa: E731
                                               (w / "AustrianLawLean" / "ABGB" / f"{n}.lean").read_text(encoding="utf-8"))
            self.assertEqual(kopf("A"), z("A", "a2"))
            self.assertEqual(kopf("B"), z("B", "b-main"))
            self.assertEqual(kopf("N"), z("N", "neu"))
            self.assertEqual(len(konflikte), 1, konflikte)
            self.assertIn("ABGB/B.lean", konflikte[0])
            self.assertEqual((w / me.TEXT).read_text(encoding="utf-8"), "Vorwort.\n\nText.\nZweig.\n")
            self.assertEqual(collections.Counter(geaendert)["AustrianLawLean/ABGB/A.lean"], 1)


if __name__ == "__main__":
    unittest.main()
