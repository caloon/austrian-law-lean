#!/usr/bin/env python3
"""Offline-Tests für `tools/rechtsprechung_seite.py` (Rechtsprechung als Tabelle in der API-Dokumentation und Detailseiten).

Läuft ohne Netzwerkzugriff und mit der Standardbibliothek:
    python3 verify/test_rechtsprechung.py

Geprüft wird: der Parser an Beispielen der verschiedenen Formate der Listenpunkte (und dass nicht Eindeutiges Liste bleibt); die Ersetzung
an einem gekürzten Ausschnitt der Seite `DurchfuehrungSchiedsverfahren594` aus doc-gen4 (`verify/fixtures/rechtsprechung/`), samt
Mutationen (falsche Zahl der Listenpunkte, Nummer fehlt); die Querverweise Modul ↔ Detailseite (Seite und Anker) an diesem Ausschnitt und
am ganzen Repository; die Aufteilung großer Gesetze; und dass in der Tabelle kein Wortlaut (»…«) steht.
"""
from __future__ import annotations

import posixpath
import re
import shutil
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

import rechtsprechung_seite as rs  # noqa: E402

FIXTURE = ROOT / "verify" / "fixtures" / "rechtsprechung"
MODUL = "AustrianLawLean.ZPO.Durchfuehrung594"


def wurzel_mit(fixture_lean: Path, *weitere: tuple[str, str]) -> Path:
    """Ein Wegwerf-Wurzelverzeichnis mit `site/gesetze/liste.json`, der Fixture als `AustrianLawLean/ZPO/Durchfuehrung594.lean` und
    weiteren Modulen (Pfad, Inhalt)."""
    w = Path(tempfile.mkdtemp(prefix="rs-test-"))
    (w / "site" / "gesetze").mkdir(parents=True)
    shutil.copy(ROOT / "site" / "gesetze" / "liste.json", w / "site" / "gesetze" / "liste.json")
    (w / "AustrianLawLean" / "ZPO").mkdir(parents=True)
    shutil.copy(fixture_lean, w / "AustrianLawLean" / "ZPO" / "Durchfuehrung594.lean")
    for pfad, inhalt in weitere:
        (w / pfad).parent.mkdir(parents=True, exist_ok=True)
        (w / pfad).write_text(inhalt, encoding="utf-8")
    return w


def modul_text(*punkte: str) -> str:
    return "/-!\n# Test\n\n## Rechtsprechung\n\nAbgefragt.\n\n" + "\n".join(punkte) + "\n-/\n"


class ParserTest(unittest.TestCase):
    def eins(self, text: str) -> rs.Rechtssatz:
        r = rs.parse_punkt(text)
        self.assertIsNotNone(r, text)
        self.assertEqual(len(r), 1)
        return r[0]

    def test_format_paragraph_gericht_nummer_fett(self) -> None:
        s = self.eins("§ 594, OGH **RS0118799** (`ECLI:AT:OGH0002:2004:RS0118799`, 5Ob123/03d; 3Ob24/15y; 2015-11-18): »Ein Schiedsspruch ist …« "
                      "Einordnung: Kein Schiedsspruch ohne Schriftform (eine Entscheidung von 2015); nicht modelliert.")
        self.assertEqual((s.nr, s.gericht, s.stelle, s.jahre, s.datum), ("RS0118799", "OGH", "§ 594", (2004, 2015), "2015-11-18"))
        self.assertEqual(s.gz, "5Ob123/03d; 3Ob24/15y")
        self.assertEqual(s.ecli, "ECLI:AT:OGH0002:2004:RS0118799")
        self.assertEqual(s.wortlaut, "Ein Schiedsspruch ist …")
        self.assertEqual(s.kurz, "Kein Schiedsspruch ohne Schriftform")   # Teilsatz vor „;“, ohne „(eine Entscheidung von …)“
        self.assertEqual(s.modell, "nein")

    def test_format_alles_in_fett(self) -> None:
        s = self.eins("**§ 139, OGH RS0133568** (`ECLI:AT:OGH0002:2021:RS0133568`): »Eine rechtswidrige „Kindesabnahme“ verstößt gegen § 139 ABGB.« "
                      "Das trägt das Feld `kindesabnahme`.")
        self.assertEqual((s.nr, s.gericht, s.stelle, s.jahre), ("RS0133568", "OGH", "§ 139", (2021, 2021)))
        self.assertEqual(s.einordnung, "Das trägt das Feld `kindesabnahme`.")
        self.assertEqual(s.kurz, "Das trägt das Feld kindesabnahme.")   # ohne Code-Auszeichnung

    def test_format_gericht_zuerst_stelle_in_klammer(self) -> None:
        s = self.eins("**OGH RS0142696** (2Ob97/25s, 18. 9. 2025, `ECLI:AT:OGH0002:2025:RS0142696`, § 153 Abs 1): »Ein Antrag …« Das Modell setzt das um.")
        self.assertEqual((s.gericht, s.stelle, s.datum, s.jahre), ("OGH", "§ 153 Abs 1", "2025-09-18", (2025, 2025)))

    def test_format_nur_nummer_und_zu_stelle(self) -> None:
        s = self.eins("**RS0111115** (`ECLI:AT:OGH0002:1998:RS0111115`, 7Ob251/98g; 3Ob12/00m; 2000-07-12), zu § 31: »Damit für die …« Einordnung: Kurz.")
        self.assertEqual((s.gericht, s.stelle, s.jahre), ("OGH", "§ 31", (1998, 2000)))   # Gericht aus der ECLI

    def test_zweite_instanz(self) -> None:
        s = self.eins("§ 454, LG (zweite Instanz, Rechtssatz RWZ0000230; nicht OGH) **RWZ0000230** (`ECLI:AT:LG00003:2022:RWZ0000230`, 34R176/22t; "
                      "2025-07-22): »Außerhalb …« Einordnung: Possessorischer Anspruch.")
        self.assertEqual((s.nr, s.gericht, s.stelle), ("RWZ0000230", "LG", "§ 454"))
        s = self.eins("§ 369, OLG Wien **RW0000912** (`ECLI:AT:OLG0009:2018:RW0000912`, 129R63/18k; 2018-07-16): »Augenschein.« Einordnung: Analog.")
        self.assertEqual(s.gericht, "OLG Wien")

    def test_art_und_mehrere_paragraphen(self) -> None:
        self.assertEqual(self.eins("Art. 65, OGH **RS0119620** (`ECLI:AT:OGH0002:2005:RS0119620`): »Text.« Einordnung: E.").stelle, "Art 65")
        self.assertEqual(self.eins("§§ 43, 44, OGH **RS0119774** (`ECLI:AT:OGH0002:2005:RS0119774`): »Text.« Einordnung: E.").stelle, "§§ 43, 44")

    def test_ohne_wortlaut_mit_einordnung(self) -> None:
        s = self.eins("§ 512, OGH **RS0043753** (`ECLI:AT:OGH0002:1988:RS0043753`, 4Ob622/88; 1988-12-13): Wortlaut hier nicht zitiert. Einordnung: Mutwillensstrafe.")
        self.assertIsNone(s.wortlaut)
        self.assertEqual(s.einordnung, "Mutwillensstrafe.")

    def test_mehrere_rechtssaetze_in_einem_punkt(self) -> None:
        r = rs.parse_punkt("**§ 612, OGH RS0012543** (`ECLI:AT:OGH0002:1965:RS0012543`, 1965): »Erster.« **RS0012544** (`ECLI:AT:OGH0002:1982:RS0012544`, 1982): »Zweiter.«")
        self.assertEqual([x.nr for x in r], ["RS0012543", "RS0012544"])
        self.assertEqual(r[1].stelle, "§ 612")   # gilt weiter
        self.assertEqual(r[1].wortlaut, "Zweiter.")

    def test_nicht_eindeutiges_bleibt_liste(self) -> None:
        for text in (
            "**§ 141 und § 143:** Die gelesenen Rechtssätze betreffen den Unterhalt; nicht verwertet.",                  # keine Nummer
            "§ 5, gelesen, nicht verwertet: RS0075260 (kein Verzicht auf das Rechtsmittel).",                           # Hinweis
            "**VwGH Ra 2023/12/0127** (ECLI:AT:VWGH:2026:RA2023120127.L03): »Das Recht auf Akteneinsicht …«",            # kein Rechtssatz mit Nummer
            "**RS0133896** (OGH 10 ObS 82/21p, ECLI:AT:OGH0002:2022:RS0133896): „Wortlaut in Anführungszeichen für Normen.“",   # Wortlaut nicht in »…«
            "**§ 358, OGH RS0010444** (`ECLI:AT:OGH0002:1961:RS0010444`): »A.« **RS0010457**: Kurz. **RS0010415** und **RS0107334**: Beide.",  # Teil unklar
            "Gestrichen: § 38, OLG **RW0000932** (Zuständigkeit): nicht modelliert.",                                      # gestrichen
        ):
            self.assertIsNone(rs.parse_punkt(text), text)

    def test_modell_nur_wenn_sicher(self) -> None:
        self.assertEqual(rs.modell_aus("Betrifft X; nicht modelliert."), "nein")
        self.assertEqual(rs.modell_aus("Das Feld; modelliert in `foo`."), "ja")
        self.assertEqual(rs.modell_aus("Das Modell nimmt es als Eingabe."), "")
        self.assertEqual(rs.modell_aus("Teils modelliert in `foo`, teils nicht modelliert."), "")

    def test_kurz_einordnung(self) -> None:
        lang = "Wort " * 60
        k = rs.kurz_einordnung(lang)
        self.assertLessEqual(len(k), rs.KURZ_MAX)
        self.assertTrue(k.endswith("…"))
        self.assertEqual(rs.kurz_einordnung("Eins; zwei."), "Eins")
        self.assertEqual(rs.kurz_einordnung("Eine Regel (eine Entscheidung von 2020); modelliert in `x`."), "Eine Regel")
        self.assertEqual(rs.kurz_einordnung("Kurz."), "Kurz.")

    def test_abschnitt_lesen(self) -> None:
        q = ("/-!\n## Rechtsprechung\n\nIntro.\n\n* Eins\n  weiter\n* Zwei\n  * innen\n* Drei\n\n## Befunde\n\n* kein Punkt\n-/\n")
        p = rs.abschnitt_lesen(q)
        self.assertEqual([x.text for x in p], ["Eins weiter", "Zwei * innen", "Drei"])
        self.assertTrue(p[1].unterpunkte)
        self.assertIsNone(rs.abschnitt_lesen("/-! ## Nichts -/"))


class ErsetzungTest(unittest.TestCase):
    def setUp(self) -> None:
        self.wurzel = wurzel_mit(FIXTURE / "Durchfuehrung594.lean")
        self.addCleanup(shutil.rmtree, self.wurzel)
        self.daten = rs.lade(self.wurzel)
        self.m = self.daten.module[0]
        self.html = (FIXTURE / "594-ausschnitt.html").read_text(encoding="utf-8")

    def test_zaehlung(self) -> None:
        self.assertEqual(len(self.m.punkte), 6)
        self.assertEqual(sum(1 for g in self.m.saetze if g), 5)

    def test_tabelle_ersetzt_liste(self) -> None:
        neu, ausgang = rs.seite_ersetzen(self.html, self.m, self.daten.seite_von)
        self.assertEqual(ausgang, "teilweise")
        self.assertEqual(neu.count("<tr id="), 5)
        self.assertEqual(neu.count("<thead>"), 1)
        # Hinweis ohne Nummer bleibt als Liste, die Überschrift, der Rest der Seite und der Abschnitt „Spannungen“ bleiben
        self.assertIn("<ul><li>Gelesen, nicht verwertet: RS0000001", neu)
        self.assertIn('<h2 id="Spannungen"', neu)
        self.assertIn("<p>Davor.</p>", neu)
        self.assertIn("<p>Danach.</p>", neu)
        self.assertNotIn("<li><strong>", neu.split('<div class="rs-tabelle">')[1].split("</table>")[0])   # Tabelle ohne Listenpunkte
        # kein Wortlaut in der Tabelle
        tabelle = neu[neu.index('<div class="rs-tabelle">'):neu.index("</table>")]
        self.assertNotIn("»", tabelle)
        self.assertNotIn("«", tabelle)
        self.assertNotIn("Durchführung einer Verhandlung im Wege der Videokonferenz bildet", tabelle)

    def test_zeilen_und_links(self) -> None:
        neu, _ = rs.seite_ersetzen(self.html, self.m, self.daten.seite_von)
        zeile = re.search(r'<tr id="rs-RS0133230">(.*?)</tr>', neu).group(1)
        self.assertIn('<td class="rs-stelle">§ 594</td>', zeile)
        self.assertIn('href="../../../rechtsprechung/zpo.html#RS0133230">RS0133230</a>', zeile)   # von docs/AustrianLawLean/ZPO/X.html zur Wurzel
        self.assertIn("<td>OGH</td>", zeile)
        self.assertIn('<td class="rs-zeit">2020</td>', zeile)
        self.assertIn("Videokonferenz ist auch bei Widerspruch einer Partei kein Ablehnungsgrund", zeile)
        self.assertIn("2004–2015", neu)   # RS0118799: von der ECLI bis zur letzten Entscheidung

    def test_modul_zu_detailseite_und_zurueck(self) -> None:
        neu, _ = rs.seite_ersetzen(self.html, self.m, self.daten.seite_von)
        seiten = {s["rel_url"]: s["body"] for s in rs.seiten_html(self.daten, lambda v: v.anker)}
        self.assertEqual(list(seiten), ["rechtsprechung/zpo.html"])
        detail = seiten["rechtsprechung/zpo.html"]
        # Modul → Detailseite: jeder Link der Tabelle hat seinen Anker auf der Seite
        for href in re.findall(r'href="\.\./\.\./\.\./(rechtsprechung/[^"#]*)#([^"]+)"', neu):
            self.assertIn(href[0], seiten)
            self.assertIn(f'id="{href[1]}"', detail)
        # Detailseite → Modul: jeder Link zurück zeigt auf eine Zeile der Tabelle
        zurueck = re.findall(r'href="\.\./docs/AustrianLawLean/ZPO/Durchfuehrung594\.html#([^"]+)"', detail)
        self.assertEqual(len(zurueck), 5)
        for anker in zurueck:
            self.assertIn(f'<tr id="{anker}">', neu)
        # Wortlaut steht auf der Detailseite in »…«
        self.assertIn("»Die Durchführung einer Verhandlung im Wege der Videokonferenz bildet", detail)
        self.assertIn('<section class="rs" id="RS0133230">', detail)

    def test_mutation_zaehlung(self) -> None:
        # ein Listenpunkt mehr im HTML als in der Quelle: die Seite bleibt unverändert
        mut = self.html.replace("</ul>", "<li>Extra</li></ul>", 1)
        neu, ausgang = rs.seite_ersetzen(mut, self.m, self.daten.seite_von)
        self.assertEqual((neu, ausgang), (mut, "Zählung"))

    def test_mutation_nummer_fehlt(self) -> None:
        mut = self.html.replace("RS0133231", "RS9999999")
        neu, ausgang = rs.seite_ersetzen(mut, self.m, self.daten.seite_von)
        self.assertEqual((neu, ausgang), (mut, "Prüfung"))

    def test_ohne_ueberschrift_oder_liste(self) -> None:
        self.assertEqual(rs.seite_ersetzen("<p>nichts</p>", self.m, self.daten.seite_von)[1], "keine Überschrift")
        self.assertEqual(rs.seite_ersetzen('<h2 id="Rechtsprechung">R</h2><p>x</p>', self.m, self.daten.seite_von)[1], "keine Liste")

    def test_docs_umstellen_und_css(self) -> None:
        docs = Path(tempfile.mkdtemp(prefix="rs-docs-"))
        self.addCleanup(shutil.rmtree, docs)
        (docs / "AustrianLawLean" / "ZPO").mkdir(parents=True)
        (docs / "AustrianLawLean" / "ZPO" / "Durchfuehrung594.html").write_text(self.html, encoding="utf-8")
        (docs / "style.css").write_text("body{}", encoding="utf-8")
        z = rs.docs_umstellen(docs, self.daten)
        self.assertEqual((z["module_umgestellt"], z["module_unveraendert"], z["punkte_umgestellt"], z["punkte_unveraendert"]), (1, 0, 5, 1))
        self.assertEqual(z["umgestellt"], {MODUL})
        self.assertIn(".rs-tabelle", (docs / "style.css").read_text(encoding="utf-8"))
        self.assertIn("1 Module mit Tabelle", rs.zaehlung_text(self.daten, z))

    def test_rechtssatz_in_zwei_modulen_ein_eintrag(self) -> None:
        zweites = modul_text("* § 595, OGH **RS0133230** (`ECLI:AT:OGH0002:2020:RS0133230`, 18ONc3/20s; 2020-07-23): »Kurz.« Einordnung: Andere Einordnung im zweiten Modul.")
        w = wurzel_mit(FIXTURE / "Durchfuehrung594.lean", ("AustrianLawLean/ZPO/Zweites.lean", zweites))
        self.addCleanup(shutil.rmtree, w)
        d = rs.lade(w)
        self.assertEqual(len(d.gesetze), 1)
        en = d.gesetze[0].eintraege["RS0133230"]
        self.assertEqual(len(en.vorkommen), 2)
        self.assertEqual(en.wortlaut, "Die Durchführung einer Verhandlung im Wege der Videokonferenz bildet im Schiedsverfahren auch dann keinen "
                                      "Ablehnungsgrund, wenn sich eine Partei dagegen ausgesprochen hat.")   # der längere Wortlaut gilt
        detail = rs.seiten_html(d, lambda v: v.anker)[0]["body"]
        self.assertEqual(detail.count('id="RS0133230"'), 1)
        self.assertIn("Andere Einordnung im zweiten Modul.", detail)
        self.assertIn("§ 594, § 595", detail)
        self.assertEqual(d.module[1].ids, [["rs-RS0133230"]])

    def test_gleiche_nummer_zweimal_im_modul_eigene_zeilen(self) -> None:
        m = modul_text("* § 595, OGH **RS0111662** (`ECLI:AT:OGH0002:1999:RS0111662`): »A.« Einordnung: Eins.",
                       "* § 596, OGH **RS0111662** (`ECLI:AT:OGH0002:1999:RS0111662`): »A.« Einordnung: Zwei.")
        w = wurzel_mit(FIXTURE / "Durchfuehrung594.lean", ("AustrianLawLean/ZPO/Doppelt.lean", m))
        self.addCleanup(shutil.rmtree, w)
        d = rs.lade(w)
        doppelt = next(x for x in d.module if x.name.endswith("Doppelt"))
        self.assertEqual(doppelt.ids, [["rs-RS0111662"], ["rs-RS0111662-2"]])


class LinkpruefungTest(unittest.TestCase):
    """`verify/check_links.py` kennt die neuen Anker: Detailseite → Zeile des Moduls und Modulseite → Detailseite."""

    def setUp(self) -> None:
        sys.path.insert(0, str(ROOT / "verify"))
        import check_links
        self.cl = check_links
        w = wurzel_mit(FIXTURE / "Durchfuehrung594.lean")
        self.addCleanup(shutil.rmtree, w)
        self.daten = rs.lade(w)
        self.m = self.daten.module[0]
        self.web = Path(tempfile.mkdtemp(prefix="rs-web-"))
        self.addCleanup(shutil.rmtree, self.web)
        (self.web / "index.html").write_text("<html><body>Start</body></html>", encoding="utf-8")
        for s in rs.seiten_html(self.daten, lambda v: v.anker):
            ziel = self.web / s["rel_url"]
            ziel.parent.mkdir(parents=True, exist_ok=True)
            ziel.write_text(f"<html><body>{s['body']}</body></html>", encoding="utf-8")
        (self.web / "rechtsprechung.html").write_text("<html><body>Übersicht</body></html>", encoding="utf-8")
        (self.web / "gesetze").mkdir()
        (self.web / "gesetze" / "zpo.html").write_text("<html><body>ZPO</body></html>", encoding="utf-8")
        self.quelle = lambda: rs.modul_anker(self.daten)

    def modulseite(self, mit_tabelle: bool = True) -> Path:
        html = (FIXTURE / "594-ausschnitt.html").read_text(encoding="utf-8")
        if mit_tabelle:
            html, _ = rs.seite_ersetzen(html, self.m, self.daten.seite_von)
        datei = self.web / "docs" / "AustrianLawLean" / "ZPO" / "Durchfuehrung594.html"
        datei.parent.mkdir(parents=True, exist_ok=True)
        datei.write_text(html, encoding="utf-8")
        return datei

    def test_mit_docs_alles_gut(self) -> None:
        self.modulseite()
        fehler, z = self.cl.pruefen(self.web, "/austrian-law-lean/", None, self.quelle)
        self.assertEqual(fehler, [])
        self.assertEqual(z["Modul → Rechtsprechung"], 5)

    def test_mit_docs_ohne_tabelle_fehlen_die_anker(self) -> None:
        self.modulseite(mit_tabelle=False)
        fehler, _ = self.cl.pruefen(self.web, "/austrian-law-lean/", None, self.quelle)
        self.assertTrue(any("#rs-RS0133230 fehlt" in f for f in fehler), fehler)

    def test_mit_docs_kaputter_link_der_modulseite(self) -> None:
        datei = self.modulseite()
        datei.write_text(datei.read_text(encoding="utf-8").replace("zpo.html#RS0133230", "zpo.html#RS0000000"), encoding="utf-8")
        fehler, _ = self.cl.pruefen(self.web, "/austrian-law-lean/", None, self.quelle)
        self.assertTrue(any("Anker #RS0000000 fehlt" in f for f in fehler), fehler)

    def test_ohne_docs_gegen_die_zeilen_aus_den_lean_dateien(self) -> None:
        module = {"AustrianLawLean", MODUL}
        fehler, _ = self.cl.pruefen(self.web, "/austrian-law-lean/", (module, {}), self.quelle)
        self.assertEqual(fehler, [])
        # ein Anker, den die Tabelle nicht hat
        (self.web / "rechtsprechung" / "zpo.html").write_text(
            f'<html><body><a href="../docs/AustrianLawLean/ZPO/Durchfuehrung594.html#rs-RS1111111">x</a></body></html>', encoding="utf-8")
        fehler, _ = self.cl.pruefen(self.web, "/austrian-law-lean/", (module, {}), self.quelle)
        self.assertTrue(any("rs-RS1111111" in f for f in fehler), fehler)


class RepoTest(unittest.TestCase):
    """Die Rechtsprechung des ganzen Repositorys: Querverweise und Größe."""

    @classmethod
    def setUpClass(cls) -> None:
        cls.daten = rs.lade(ROOT)
        cls.seiten = {s["rel_url"]: s["body"] for s in rs.seiten_html(cls.daten, lambda v: v.anker)}

    def test_zaehlung_wie_erwartet(self) -> None:
        q = rs.zaehlung(self.daten.module)
        self.assertGreater(q["module"], 2000)
        self.assertGreater(q["eintraege_umgestellt"], 5000)   # Ratsche nach unten: Parser verliert keine Formate
        self.assertEqual(q["eintraege_umgestellt"] + q["eintraege_unveraendert"], q["eintraege"])

    def test_jeder_link_hat_ziel(self) -> None:
        anker_je_seite = {pfad: set(re.findall(r'\sid="([^"]+)"', body)) for pfad, body in self.seiten.items()}
        modul_anker = rs.modul_anker(self.daten)
        # Modul → Detailseite
        for m in self.daten.module:
            for gruppe in m.saetze:
                for s in gruppe or []:
                    pfad = self.daten.seite_von(m.gesetz, s.nr)
                    self.assertIn(pfad, self.seiten)
                    self.assertIn(s.nr, anker_je_seite[pfad], f"{m.name} {s.nr}")
        # Detailseite → Modul
        for pfad, body in self.seiten.items():
            ups = "../" * pfad.count("/")
            for modul, anker in re.findall(r'href="' + re.escape(ups) + r'docs/([A-Za-z0-9_/]+)\.html#([^"]+)"', body):
                self.assertIn(anker, modul_anker.get(modul.replace("/", "."), set()), f"{pfad}: {modul}#{anker}")
        # Verweise zwischen den Seiten der Webseite
        for pfad, body in self.seiten.items():
            ups = "../" * pfad.count("/")
            for ziel in re.findall(r'href="(?!https?:|#)([^"#]+)"', body):
                if ziel.startswith(ups + "docs/") or ziel.startswith("../gesetze/") or ziel.startswith(ups + "gesetze/"):
                    continue
                aufgeloest = posixpath.normpath(posixpath.join(posixpath.dirname(pfad), ziel))
                self.assertTrue(aufgeloest in self.seiten or aufgeloest == "rechtsprechung.html", f"{pfad}: {ziel}")

    def test_anker_auf_der_eigenen_seite(self) -> None:
        # Links wie href="#p-1267" müssen auf der Seite selbst ein Ziel haben (Blockseiten großer Gesetze!).
        for pfad, body in self.seiten.items():
            ids = set(re.findall(r'\sid="([^"]+)"', body))
            for a in re.findall(r'href="#([^"]+)"', body):
                self.assertIn(a, ids, f"{pfad}: #{a}")

    def test_anker_eindeutig_und_seiten_nicht_zu_gross(self) -> None:
        for pfad, body in self.seiten.items():
            ids = re.findall(r'\sid="([^"]+)"', body)
            self.assertEqual(len(ids), len(set(ids)), pfad)
            self.assertLess(len(body.encode("utf-8")), 700_000, pfad)
        pfade = [s.pfad for g in self.daten.gesetze for s in g.seiten]
        self.assertEqual(len(pfade), len(set(pfade)))

    def test_tabellen_ohne_wortlaut(self) -> None:
        for m in self.daten.module:
            if any(m.saetze):
                t = rs.modul_tabelle(m, self.daten.seite_von, "../../../")
                self.assertNotIn("»", t, m.name)
                self.assertNotIn("«", t, m.name)

    def test_kurz_einordnung_laenge(self) -> None:
        for m in self.daten.module:
            for gruppe in m.saetze:
                for s in gruppe or []:
                    self.assertLessEqual(len(s.kurz), rs.KURZ_MAX + 1, (m.name, s.nr))

    def test_grosse_gesetze_geteilt(self) -> None:
        zpo = self.daten.nach_ordner["ZPO"]
        self.assertTrue(zpo.uebersicht)
        self.assertIn("rechtsprechung/zpo.html", self.seiten)
        self.assertEqual(sum(len(s.eintraege) for s in zpo.seiten), len(zpo.eintraege))   # nichts geht verloren
        kleines = self.daten.nach_ordner["AVG"]
        self.assertFalse(kleines.uebersicht)
        self.assertEqual(kleines.seiten[0].pfad, "rechtsprechung/avg.html")


if __name__ == "__main__":
    unittest.main(verbosity=1)
