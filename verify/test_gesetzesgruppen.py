#!/usr/bin/env python3
"""Offline-Tests für die Gruppen kleiner Gesetze (tools/gesetzesgruppen.py, site/gesetzesgruppen.json, site/gruppen-geo.json).

Läuft ohne Netzwerkzugriff und nur mit der Standardbibliothek (im Gate über verify/check_sources.sh):
    python3 verify/test_gesetzesgruppen.py

Geprüft wird: die Regel einer Gruppe (Titelmuster, Typ, Rechtskreis, Ausnahmen, Liste); dass jeder Eintrag aus
`site/umfang.json` höchstens einer Gruppe angehört und eine doppelte Zuordnung den Bau abbricht; die Zählungen der Seiten
gegen `site/umfang.json` (unabhängig nachgezählt) und dass die Summen der Dokumente im RIS gleich bleiben (was im Modell zählt, prüft
`verify/test_umfang_karte.py`); dass Gesetze mit
Lean-Modulen in der Liste aller Gesetze einzeln bleiben; die Orte aus den Titeln der Notarstellen-Verordnungen und ihre
Zuordnung zu Gemeinde und Bundesland (Wiener Bezirke zu Wien, nichts geraten); die Karte (Stufen, Zahlen je Land); und die Grafiken
(Monat, Jahr, Straße, Gemeinden, Grad, Nennwert, VfGH-Art aus den Titeln: echte Beispiele und Grenzfälle, nichts geraten, jede
Verordnung zählt genau einmal, Lücken stimmen).
"""
from __future__ import annotations

import json
import re
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

import gesetzesgruppen as gg  # noqa: E402

UMFANG = json.loads((ROOT / "site" / "umfang.json").read_text(encoding="utf-8"))
GEO = json.loads((ROOT / "site" / "gruppen-geo.json").read_text(encoding="utf-8"))


def eintrag(titel: str, typ: str = "V", kreis: str = "Bund", nr: str = "1", dokumente: int = 2) -> dict:
    return {"kreis": kreis, "gesetzesnummer": nr, "titel": titel, "typ": typ, "dokumente": dokumente}


class Regel(unittest.TestCase):
    def test_titel_typ_kreis(self) -> None:
        r = {"titel": "Notarstelle", "typ": ["V"], "kreis": ["Bund"]}
        self.assertTrue(gg.passt(r, eintrag("Errichtung einer Notarstelle in Schruns")))
        self.assertFalse(gg.passt(r, eintrag("Notariatsordnung", typ="BG")))
        self.assertFalse(gg.passt(r, eintrag("Errichtung einer Notarstelle in Schruns", typ="BG")))
        self.assertFalse(gg.passt(r, eintrag("Errichtung einer Notarstelle in Schruns", kreis="Tirol")))

    def test_ohne_und_liste(self) -> None:
        r = {"titel": "^Akademischer Grad", "ohne": ["7"], "liste": [["Wien", "9"]]}
        self.assertTrue(gg.passt(r, eintrag("Akademischer Grad „MSc“", nr="6")))
        self.assertFalse(gg.passt(r, eintrag("Akademischer Grad „MSc“", nr="7")))
        self.assertTrue(gg.passt(r, eintrag("ganz anders", kreis="Wien", nr="9")))
        self.assertFalse(gg.passt({"liste": [["Wien", "9"]]}, eintrag("Akademischer Grad", nr="6")))

    def test_hoechstens_eine_gruppe(self) -> None:
        gruppen = [{"id": "a", "regel": {"titel": "Notar"}}, {"id": "b", "regel": {"titel": "stelle"}}]
        with self.assertRaises(ValueError):
            gg.zuordnen([eintrag("Errichtung einer Notarstelle")], gruppen)
        self.assertEqual(gg.zuordnen([eintrag("Notariatsordnung")], gruppen), {("Bund", "1"): "a"})

    def test_kaufkraft_regel_trifft_auch_doppeltes_leerzeichen_und_gekuerzten_kurztitel(self) -> None:
        """Drei Monatsverordnungen entgingen der Regel: Nr. 157/2022 und 178/2023 (doppeltes Leerzeichen nach „von“) und Nr. 343/2022
        (der Kurztitel lässt „Kaufkraftausgleichszulagen“ aus). Fremdes darf nicht hineinkommen."""
        g = next(x for x in gg.laden() if x["id"] == "kaufkraftausgleichszulagen")["regel"]
        pre = "Festsetzung von Hundertsätzen für die Bemessung von"
        for t in (pre + " Kaufkraftausgleichszulagen für im Ausland verwendete Beamte und Vertragsbedienstete des Bundes",
                  pre + "  Kaufkraftausgleichszulagen für im Ausland verwe", pre + " für im Ausland verwendete Beamte und Vertragsbed"):
            self.assertTrue(gg.passt(g, eintrag(t)), t)
        for t in ("Festsetzung von Hundertsätzen für die Bemessung der Kaufkraft", pre + " Gebühren", "Betragsanpassung der Leistungen"):
            self.assertFalse(gg.passt(g, eintrag(t)), t)
        self.assertFalse(gg.passt(g, eintrag(pre + " Kaufkraftausgleichszulagen", typ="BG")))
        # in site/umfang.json: dieselben Treffer wie die einfache Titelsuche nach „Hundertsätze … Bemessung von“ mit Typ V, Bund
        treffer = [e["gesetzesnummer"] for e in UMFANG["gesetze"] if gg.passt(g, e)]
        suche = [e["gesetzesnummer"] for e in UMFANG["gesetze"] if e["kreis"] == "Bund" and e["typ"] == "V"
                 and gg.glatt(e["titel"] or "").startswith(pre + " ")
                 and ("Kaufkraftausgleichszulagen" in e["titel"] or "für im Ausland verwendete" in e["titel"])]
        self.assertEqual(sorted(treffer), sorted(suche))
        for nr in ("20011887", "20012011", "20012283"):
            self.assertIn(nr, treffer)

    def test_echte_gruppen_ohne_doppel(self) -> None:
        gruppen = gg.laden()
        zu = gg.zuordnen(UMFANG["gesetze"], gruppen)   # bricht bei doppelter Zuordnung ab
        self.assertTrue(set(zu.values()) == {g["id"] for g in gruppen}, "jede Gruppe hat Einträge")

    def test_rechtsgrundlagen_nicht_in_der_gruppe(self) -> None:
        gruppen = gg.laden()
        zu = gg.zuordnen(UMFANG["gesetze"], gruppen)
        for g in gruppen:
            for k, nr in g.get("rechtsgrundlagen", []):
                self.assertNotIn((k, nr), zu, f"{g['id']}: Rechtsgrundlage {nr} darf nicht selbst gruppiert sein")
        titel = {(e["kreis"], e["gesetzesnummer"]): e["titel"] for e in UMFANG["gesetze"]}
        notare = [titel[k] for k, i in zu.items() if i == "notare"]
        self.assertFalse(any(re.search(r"Notariat", t) for t in notare), "Notariatsordnung u. ä. bleiben einzeln")


class Zaehlung(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.daten = {d["id"]: d for d in gg.alle_daten()}

    def test_zahlen_gegen_umfang(self) -> None:
        for g in gg.laden():
            r = g["regel"]
            # unabhängig nachgezählt: direkt mit re und den Feldern von site/umfang.json
            m = [e for e in UMFANG["gesetze"] if re.search(r["titel"], e["titel"] or "")
                 and e["typ"] in r.get("typ", [e["typ"]]) and e["kreis"] in r.get("kreis", [e["kreis"]])]
            d = self.daten[g["id"]]
            self.assertEqual(d["n"], len(m), g["id"])
            self.assertEqual(d["dokumente"], sum(e["dokumente"] for e in m), g["id"])
            self.assertEqual(len(d["zeilen"]), d["n"])

    def test_notare_rund_240(self) -> None:
        d = self.daten["notare"]
        self.assertGreaterEqual(d["n"], 230)
        self.assertTrue(all(z["typ"] == "V" and z["kreis"] == "Bund" for z in d["zeilen"]))

    def test_summen_unveraendert(self) -> None:
        """Die Gruppen ändern nichts an der Gesamtzahl der Dokumente im RIS (site/umfang.json); die Zahl im Modell: test_umfang_karte.py."""
        for kreis, soll in UMFANG["dokumente"].items():
            ist = sum(e["dokumente"] for e in UMFANG["gesetze"] if (e["kreis"] == "Bund") == (kreis == "Bund"))
            self.assertEqual(ist, soll, kreis)

    def test_uebersicht_und_lean_module(self) -> None:
        zeilen, weg = gg.uebersicht()
        self.assertEqual({z["id"]: z["n"] for z in zeilen}, {i: d["n"] for i, d in self.daten.items()})
        stand = gg._stand(ROOT)
        self.assertFalse(weg & gg.im_modell(stand), "Gesetze mit Lean-Modulen bleiben einzeln in der Liste")
        # künstlich: ein Mitglied mit Lean-Modul bleibt einzeln
        gruppen = [{"id": "x", "regel": {"titel": "^Errichtung"}}]
        zu = gg.zuordnen([eintrag("Errichtung A", nr="1"), eintrag("Errichtung B", nr="2")], gruppen)
        modell = gg.im_modell({"normen": [{"gesetzesnummer": "2", "dateien": ["A.lean"]}]})
        self.assertEqual({k for k in zu if k not in modell}, {("Bund", "1")})

    def test_liste_aller_gesetze(self) -> None:
        import gesetze_seite as gs
        _, seiten, zahlen = gs.baue(ROOT)
        _, weg = gg.uebersicht()
        self.assertFalse({(z["kreis"], z["nr"]) for z in zahlen["alle"]} & weg, "gruppierte Einträge nicht einzeln")
        self.assertEqual([g["id"] for g in zahlen["alle_daten"]["gruppen"]], [g["id"] for g in gg.laden()])
        alle = next(s["md"] for s in seiten if s["rel_url"] == "gesetze/alle.html")
        for g in gg.laden():
            self.assertIn(f'href="gesetze/gruppen/{g["id"]}.html"', alle)


class Orte(unittest.TestCase):
    orte = gg.Orte(GEO)

    def test_titel(self) -> None:
        faelle = {
            "Errichtung einer Notarstelle in Schruns": ["Schruns"],
            "Errichtung einer dritten Notarstelle in Wien-Döbling": ["Wien-Döbling"],
            "Errichtung einer neunten Notarstelle in der Landeshauptstadt Salzburg": ["Salzburg"],
            "Errichtung einer zweiten Notarstelle in der Stadt Schwaz": ["Schwaz"],
            "Errichtung je einer zweiten Notarstelle in Kitzbühel, Kufstein und Lienz": ["Kitzbühel", "Kufstein", "Lienz"],
            "Errichtung je einer zweiten Notarstelle in Gänserndorf und in Gmunden": ["Gänserndorf", "Gmunden"],
            "Errichtung einer 6. Notarstelle in Innsbruck und einer 2. Notarstelle in Feldkirch": ["Innsbruck", "Feldkirch"],
            "Verlegung einer Notarstelle von Dornbirn nach Lustenau": ["Dornbirn", "Lustenau"],
            "Verlegung des Amtssitzes der Notarstelle Wien – Neubau I nach Wien – Josefstadt": ["Wien-Neubau", "Wien-Josefstadt"],
            "Errichtung von zwei Notarstellen in Wien-Penzing und Auflassung einer Notarstelle in Wien-Hietzing":
                ["Wien-Penzing", "Wien-Hietzing"],
            "Errichtung einer dritten Notarstelle in Hall in Tirol": ["Hall in Tirol"],
            "Auflassung der Notarstelle Geras": ["Geras"],
            "Vorgang bei der Erledigung des Besetzungsaktes über eine Notarstelle": [],
            "Notarstellen im Sprengel des Landesgerichtes für Zivilrechtssachen Wien": [],
        }
        for titel, soll in faelle.items():
            self.assertEqual(gg.notar_orte(titel), (soll, False), titel)

    def test_abgeschnitten(self) -> None:
        t = "Errichtung einer vierten Notarstelle in Klagenfurt und Verlegung des Amtssitzes der Notarstelle Matz"
        self.assertEqual(gg.notar_orte(t), (["Klagenfurt", "Matz"], True))

    def test_bundesland(self) -> None:
        faelle = {"Wien-Döbling": "Wien", "Wien": "Wien", "Schruns": "Vorarlberg", "Klagenfurt": "Kärnten",
                  "Sankt Pölten": "Niederösterreich", "Hall in Tirol": "Tirol", "Oberzeiring": "Steiermark",
                  "Matrei in Osttirol": "Tirol", "Eisenstadt": "Burgenland", "Wr. Neustadt": "Niederösterreich"}
        for ort, land in faelle.items():
            gefunden, grund = self.orte.suchen(ort)
            self.assertIsNotNone(gefunden, f"{ort}: {grund}")
            self.assertEqual(gefunden["land"], land, ort)

    def test_nicht_geraten(self) -> None:
        for ort in ("Krumbach", "Mühldorf", "Matz", "Wien-Simm", "Niemandsdorf"):
            self.assertIsNone(self.orte.suchen(ort)[0], ort)
        self.assertIn("mehrere", self.orte.suchen("Krumbach")[1])
        self.assertIsNotNone(self.orte.suchen("Krumbach", "Niederösterreich")[0], "eindeutig im Land")
        self.assertIsNone(self.orte.suchen("Schruns", "Niederösterreich")[0])

    def test_ergaenzen(self) -> None:
        self.assertEqual(self.orte.ergaenzen("Wien-Simm"), "Wien-Simmering")
        self.assertIsNone(self.orte.ergaenzen("Matz"), "zwei Gemeinden beginnen so")
        self.assertIsNone(self.orte.ergaenzen("Wien-Si"), "Bruchstück zu kurz")
        self.assertIsNone(self.orte.ergaenzen("Kla"), "Bruchstück zu kurz")

    def test_daten_notare(self) -> None:
        d = {x["id"]: x for x in gg.alle_daten()}["notare"]
        abgeschnitten = [n for n in d["nicht_zugeordnet"] if n["ort"] in ("Matz", "Wien-Simm")]
        self.assertEqual([n["ort"] for n in abgeschnitten], ["Matz"], "mehrdeutig abgeschnittene Orte werden nicht geraten")
        simmering = [o for z in d["zeilen"] for o in z["orte"] if o["name"] == "Wien-Simmering"]
        self.assertTrue(simmering and all(o["land"] == "Wien" for o in simmering), "„Wien-Simm“ eindeutig ergänzt")
        for z in d["zeilen"]:
            for o in z["orte"]:
                if o["land"] == "Wien":
                    self.assertTrue(o["name"] == "Wien" or o["name"].startswith("Wien-"), o)
        k = d["karte"]
        # Zahl je Land unabhängig nachgezählt: Verordnungen, die einen Ort im Land nennen
        for land in k["laender"]:
            soll = sum(1 for z in d["zeilen"] if any(o["land"] == land["name"] for o in z["orte"]))
            self.assertEqual(land["n"], soll, land["name"])
            self.assertEqual(land["stufe"] == 0, soll == 0)
        self.assertEqual(sum(1 for o in k["orte"] if o["land"] == "Wien"), 1, "Wien ist ein Punkt")


class Karte(unittest.TestCase):
    def test_stufen(self) -> None:
        self.assertEqual([gg.stufe(n, 48) for n in (0, 1, 10, 11, 48)], [0, 1, 1, 2, 5])
        self.assertEqual(gg.stufen_grenzen(5), ["1", "2", "3", "4", "5"])
        self.assertEqual(gg.stufen_grenzen(48)[0], "1–10")

    def test_geodaten(self) -> None:
        self.assertEqual(GEO["lizenz"], "CC BY 4.0")
        self.assertIn("Statistik Austria", GEO["quelle"])
        self.assertEqual(sorted(l["name"] for l in GEO["laender"]), sorted(GEO["land_nach_ziffer"].values()))
        self.assertLess(sum(len(l["d"]) for l in GEO["laender"]), 30000, "Grenzen stark vereinfacht")
        self.assertEqual(GEO["gemeinden"]["Wien-Döbling"][0][0][0], "9")


class Titelparser(unittest.TestCase):
    """Die Auswertungen der Grafiken lesen nur, was im Titel eindeutig steht (echte Titel aus site/umfang.json und
    site/gruppen-titel.json, dazu Grenzfälle)."""

    def test_kaufkraft_monat(self) -> None:
        f = gg.kaufkraft_monat
        pre = "Festsetzung von Hundertsätzen für die Bemessung von Kaufkraftausgleichszulagen"
        self.assertEqual(f(pre + " - April 2010"), (2010, 4))
        self.assertEqual(f(pre + "  - Oktober 2017"), (2017, 10), "doppeltes Leerzeichen")
        self.assertEqual(f(pre + " für im Ausland verwendete Beamte  und Vertragsbedienstete des Bundes – Jänner 2022 "), (2022, 1))
        self.assertEqual(f(pre + " - Januar 2022"), (2022, 1), "Januar wie Jänner")
        self.assertIsNone(f(pre + " für im Ausland verwen"), "abgeschnitten: kein Monat, nicht geraten")
        self.assertIsNone(f(pre + " - Mai"), "ohne Jahr")
        self.assertIsNone(f(pre + " - Smarch 2010"))

    def test_rechnungsabschluss(self) -> None:
        f = gg.rechnungsabschluss_jahr
        self.assertEqual(f("Genehmigung des Bundesrechnungsabschlusses für das Jahr 1993"), 1993)
        self.assertIsNone(f("Genehmigung des Bundesrechnungsabschlusses für die Jahre 1993 und 1994"))
        self.assertIsNone(f("Genehmigung des Bundesrechnungsabschlusses"))

    def test_jahr_im_titel(self) -> None:
        f = gg.jahr_im_titel
        self.assertEqual(f("Section Control-Messstreckenverordnung A 9 Schartnerkogeltunnel 2023"), 2023)
        self.assertEqual(f("Section Control-Messstreckenverordnung A 4 Knoten Prater 2026 Phase 4"), 2026, "„Phase 4“ ist kein Jahr")
        self.assertIsNone(f("Section Control-Messstreckenverordnung Tunnel Donnersberg 2018-2019"), "zwei Jahre: nicht geraten")
        self.assertIsNone(f("Section Control-Messstreckenverordnung Ybbs"))

    def test_strassen(self) -> None:
        f = gg.strassen_im_titel
        self.assertEqual(f("Bestimmung des Straßenverlaufes der A 2 Süd Autobahn – Anschlußstelle Velden/West"), ["A 2"])
        self.assertEqual(f("Bestimmung des Straßenverlaufes der A4 Ost Autobahn im Bereich der Gemeinden X"), ["A 4"], "A4 wie A 4")
        self.assertEqual(f("… der B 3 Donau Straße und der B 227 Donaukanal Straße im Bereich …"), ["B 3", "B 227"])
        self.assertEqual(f("… der A 2 Süd Autobahn – Anschlußstelle Wolfsberg/Nord und der B 70 b Packer Straße"), ["A 2", "B 70b"])
        self.assertEqual(f("… der B 61a Pullendorfer Straße"), ["B 61a"])
        self.assertEqual(f("… Knoten Eibesbrunn A 5/S 1/B 7 im Bereich …"), ["A 5", "S 1", "B 7"])
        self.assertEqual(f("Section Control-Messstreckenverordnung II Generalerneuerung 2016 A 4"), ["A 4"])
        self.assertEqual(f("Section Control-Messstreckenverordnung Plabutschtunnel"), [], "keine Straße im Titel")
        self.assertEqual(f("Phase 4 des Bauvorhabens"), [], "„Phase 4“ ist keine Straße")
        self.assertEqual(sorted(["B 1", "A 10", "S 2", "A 2", "L 209"], key=gg.strassen_schluessel),
                         ["A 2", "A 10", "S 2", "B 1", "L 209"])

    def test_strassen_orte(self) -> None:
        f = gg.strassen_orte
        self.assertEqual(f("Bestimmung des Straßenverlaufes der A 11 Karawanken Autobahn im Bereich der Stadt Villach"), (["Villach"], False))
        self.assertEqual(f("… der B 81 Bleiburger Straße im Bereich der Gemeinden Eberndorf und Globasnitz"), (["Eberndorf", "Globasnitz"], False))
        lang = ("… der A 4 Ost Autobahn im Bereich der Gemeinden Fischamend, Haslau-Maria Ellend, Enzersdorf an der Fischa "
                "und Göttlesbrunn-Arbesthal")
        self.assertEqual(f(lang)[0], ["Fischamend", "Haslau-Maria Ellend", "Enzersdorf an der Fischa", "Göttlesbrunn-Arbesthal"])
        self.assertTrue(f(lang)[1], "ab 100 Zeichen gilt der Titel als möglicherweise abgeschnitten (nur ohne vollen Titel relevant)")
        self.assertEqual(f("… der A 2 Süd Autobahn im Bereich der Stadtgemeinde Völkermarkt"), (["Völkermarkt"], False))
        self.assertEqual(f("… der S 31 Burgenland Schnellstraße im Bereich der Freistadt Eisenstadt"), (["Eisenstadt"], False))
        self.assertEqual(f("… der A 23 Südosttangente Wien im Bereich der Stadt Wien"), (["Wien"], False))
        self.assertEqual(f("… der A 2 Süd Autobahn – Anschlußstelle Gailtal"), ([], False), "kein Bereich im Titel")
        self.assertEqual(f("Bestimmung des Straßenverlaufes der B 50, Änderung des Straßenverlaufes der L 209 und Verlängerung d"), ([], False))

    def test_strassen_orte_nicht_geraten(self) -> None:
        orte = gg.Orte(GEO)
        self.assertIsNone(orte.suchen("Keniaten in Tirol")[0], "Schreibfehler im RIS-Titel wird nicht korrigiert")
        self.assertIsNotNone(orte.suchen("Villach")[0])
        self.assertEqual(orte.suchen("Wien")[0]["land"], "Wien")

    def test_grad(self) -> None:
        f = gg.grad_art
        self.assertEqual(f("Akademischer Grad „Master of Science“, Universitätslehrgang „Nursing Science“"), "Master of Science")
        self.assertEqual(f("Akademischer Grad „Master of Science (Orale Chirurgie)“, Universitätslehrgang „Orale Chirurgie“"), "Master of Science")
        self.assertEqual(f("Akademischer Grad „Master of Advanced Studies (Organisationsentwicklung in Dienstleistungsunternehme"),
                         "Master of Advanced Studies", "abgeschnitten, aber der Grad steht davor")
        self.assertEqual(f("Akademischer Grad und Universitätslehrgang „Master of Fine Arts in New Media“ der Donau-Universität"),
                         "Master of Fine Arts in New Media")
        self.assertEqual(f("Akademischer Grad „Master of Science“ – „MSc“, Universitätslehrgang „Interdisziplinäre Zahnmedizin“"), "Master of Science")
        self.assertIsNone(f("Akademischer Grad „Master of Science, Universitätslehrgang „Nachhaltiger Urbanismus (MSc)“"),
                          "Anführungszeichen im RIS-Titel falsch gesetzt: nicht geraten")

    def test_nennwert(self) -> None:
        f = gg.nennwert
        self.assertEqual(f("Ausgabe von Scheidemünzen zu 500 Schilling „100 Jahre Wiener Rathaus“"), ("Schilling", 500))
        self.assertEqual(f("Ausgabe von Scheidemünzen zu 10 Groschen"), ("Groschen", 10))
        self.assertEqual(f("Ausgabe von Scheidemünzen zu 50 Schilling  „WIG 74 – Wiener Internationale Gartenschau 1974“"), ("Schilling", 50))
        self.assertIsNone(f("Ausgabe von Scheidemünzen"))

    def test_vfgh(self) -> None:
        a, w = gg.vfgh_art, gg.vfgh_wortlaut
        self.assertEqual(a("Kompetenzfeststellung durch den VfGH"), "Kompetenzfeststellung")
        self.assertEqual(a("VfGH - Aufhebung des § 2 Abs. 1 erster Satz der Verordnung der Gemeinde Jois"), "Aufhebung")
        self.assertEqual(a("VfGH-Aufhebung Erlaß d. BMLv"), "Aufhebung")
        self.assertEqual(a("VfGH-Ausspruch, dass § 135a des Allgemeinen Sozialversicherungsgesetzes verfassungswidrig war"), "Ausspruch")
        self.assertEqual(a("VfGH-Feststellung einer Verfassungswidrigkeit"), "Feststellung")
        self.assertEqual(a("VfGH-elektronischer Verkehr-Geschäftsordnung"), "andere")
        self.assertEqual(a("VfGH - teilweise Aufhebung der Verordnungen der Marktgemeinde Podersdorf am See"), "andere")
        self.assertEqual(w("VfGH-Ausspruch, dass § 135a des ASVG verfassungswidrig war"), "verfassungswidrig")
        self.assertEqual(w("VfGH-Feststellung einer Gesetzwidrigkeit"), "gesetzwidrig")
        self.assertEqual(w("VfGH-Ausspruch, dass die Verordnung gesetzwidrig und § 4 verfassungswidrig war"), "verfassungswidrig und gesetzwidrig")
        self.assertEqual(w("VfGH-Ausspruch, dass Wortfolgen in § 2 Abs. 1 der Verordnung für die befristete Beschäftigung von Au"), "nicht im Titel")


class Grafiken(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.daten = {d["id"]: d for d in gg.alle_daten()}

    def test_jede_grafik_bekannt_und_nur_wo_sinnvoll(self) -> None:
        mit = {i for i, d in self.daten.items() if d["grafik"]}
        self.assertEqual(mit, {"kaufkraftausgleichszulagen", "bundesrechnungsabschluesse", "section-control", "strassenverlauf",
                               "akademische-grade", "scheidemuenzen", "vfgh-kundmachungen"})
        for i in ("notare", "gemeindewappen-noe"):
            self.assertIsNone(self.daten[i]["grafik"], "die Karten von Notarstellen und Gemeindewappen bleiben, wie sie sind")
        for i in ("adr-kundmachungen", "embleme"):
            self.assertIsNone(self.daten[i]["grafik"], "bewusst keine Grafik")
            self.assertIsNone(self.daten[i]["karte"])

    def test_unbekannte_grafik_bricht_ab(self) -> None:
        import tempfile
        with tempfile.TemporaryDirectory() as t:
            (Path(t) / "site").mkdir()
            (Path(t) / "site" / "gesetzesgruppen.json").write_text(json.dumps({"gruppen": [
                {"id": "x", "regel": {"titel": "x"}, "grafik": "gibt-es-nicht"}]}), encoding="utf-8")
            with self.assertRaises(ValueError):
                gg.laden(Path(t))

    def test_zeilen_zeigen_auf_gueltige_eintraege(self) -> None:
        """Jeder Index in einer Grafik zeigt auf eine Zeile der Tabelle, und die Zahl stimmt mit den Zeilen überein."""
        for i, d in self.daten.items():
            g = d["grafik"]
            if not g:
                continue
            n = len(d["zeilen"])
            eintraege = []
            if g["raster"]:
                eintraege += [c for r in g["raster"]["zeilen"] for c in r["zellen"]]
                eintraege += [{"n": 0, "zeilen": [o["zeile"]]} for o in g["raster"]["ohne"]]
            if g["leiste"]:
                eintraege += g["leiste"]["punkte"]
            for t in g["tafeln"]:
                eintraege += t["eintraege"]
            for e in eintraege:
                self.assertTrue(all(0 <= z < n for z in e["zeilen"]), i)
                if "n" in e and e.get("status") != "x":
                    self.assertTrue(e["n"] == len(e["zeilen"]) or e["n"] == 0, i)
            self.assertTrue(g["was"] and g["titel"], i)

    def test_kaufkraft_raster(self) -> None:
        d = self.daten["kaufkraftausgleichszulagen"]
        r = d["grafik"]["raster"]
        monate = [kaufkraft for kaufkraft in (gg.kaufkraft_monat(z["titel"]) for z in d["zeilen"])]
        self.assertEqual(r["ohne"], [], "alle Titel tragen einen Monat (volle Titel aus site/gruppen-titel.json)")
        da = sum(1 for row in r["zeilen"] for c in row["zellen"] if c["status"] == "da")
        self.assertEqual(da, len(set(monate)), "ein Feld je verschiedenem Monat")
        self.assertEqual(sum(c["n"] for row in r["zeilen"] for c in row["zellen"]), d["n"], "jede Verordnung zählt genau einmal")
        luecken = [(row["label"], k + 1) for row in r["zeilen"] for k, c in enumerate(row["zellen"]) if c["status"] == "luecke"]
        erster, letzter = min(monate), max(monate)
        soll = [(j, m) for j in range(erster[0], letzter[0] + 1) for m in range(1, 13)
                if erster <= (j, m) <= letzter and (j, m) not in set(monate)]
        self.assertEqual([(int(j), m) for j, m in luecken], soll)
        for row in r["zeilen"]:
            for k, c in enumerate(row["zellen"]):
                for i in c["zeilen"]:
                    self.assertEqual(gg.kaufkraft_monat(d["zeilen"][i]["titel"]), (int(row["label"]), k + 1))

    def test_kaufkraft_luecken_synthetisch(self) -> None:
        zeilen = [{"titel": f"Festsetzung von Hundertsätzen für die Bemessung von Kaufkraftausgleichszulagen - {m} 2020"}
                  for m in ("Jänner", "März", "März", "Mai")]
        g = gg.grafik_kaufkraft(zeilen)
        zellen = g["raster"]["zeilen"][0]["zellen"]
        self.assertEqual([c["status"] for c in zellen], ["da", "luecke", "da", "luecke", "da"] + ["aussen"] * 7)
        self.assertEqual(zellen[2]["n"], 2)
        self.assertIn("Monat hat mehr als einen Eintrag", " ".join(g["text"]))

    def test_rechnungsabschluesse_leiste(self) -> None:
        d = self.daten["bundesrechnungsabschluesse"]
        p = d["grafik"]["leiste"]["punkte"]
        jahre = {gg.rechnungsabschluss_jahr(z["titel"]) for z in d["zeilen"]}
        self.assertEqual([int(x["label"]) for x in p if x["n"]], sorted(jahre))
        self.assertEqual([x["label"] for x in p if x["n"] == 0], [str(j) for j in range(min(jahre), max(jahre) + 1) if j not in jahre])

    def test_balken_zaehlen_alle(self) -> None:
        d = self.daten["scheidemuenzen"]
        t = d["grafik"]["tafeln"][0]
        self.assertEqual(sum(e["n"] for e in t["eintraege"]) + len(t["ohne"]), d["n"])
        self.assertEqual([e["label"] for e in t["eintraege"]][:2], ["1 Groschen", "2 Groschen"], "Groschen vor Schilling, nach Wert")
        d = self.daten["vfgh-kundmachungen"]
        t = d["grafik"]["tafeln"][0]
        self.assertEqual(sum(e["n"] for e in t["eintraege"]), d["n"])
        d = self.daten["akademische-grade"]
        t = d["grafik"]["tafeln"][0]
        self.assertEqual(sum(e["n"] for e in t["eintraege"]) + len(t["ohne"]), d["n"])

    def test_section_control_keine_karte(self) -> None:
        d = self.daten["section-control"]
        self.assertIsNone(d["karte"])
        t = d["grafik"]["tafeln"][0]
        self.assertEqual(sum(e["n"] for e in t["eintraege"]), sum(1 for z in d["zeilen"] if gg.strassen_im_titel(z["titel"])))
        self.assertEqual(len(t["ohne"]), sum(1 for z in d["zeilen"] if not gg.strassen_im_titel(z["titel"])))

    def test_strassenverlauf_karte_und_balken(self) -> None:
        d = self.daten["strassenverlauf"]
        self.assertEqual(d["art"], "strassen")
        k = d["karte"]
        for land in k["laender"]:
            soll = sum(1 for z in d["zeilen"] if any(o["land"] == land["name"] for o in z["orte"]))
            self.assertEqual(land["n"], soll, land["name"])
        keys = {n["zeile"] for n in d["nicht_zugeordnet"]}
        for i, z in enumerate(d["zeilen"]):
            for o in z["orte"]:
                self.assertEqual(o["land"] is None, o["gemeinde"] is None)
                if o["land"] is None:
                    self.assertIn(i, keys, "was sich nicht zuordnen lässt, steht unter „nicht zugeordnet“")
        self.assertTrue(any(z["art"] == "A 2" for z in d["zeilen"]))
        self.assertEqual(d["spalte_art"], "Straße")
        a, b = d["grafik"]["tafeln"]
        self.assertTrue(all(e["label"][0] in "AS" for e in a["eintraege"]))
        self.assertTrue(all(e["label"][0] in "BL" for e in b["eintraege"]))

    def test_volle_titel(self) -> None:
        voll = gg.volle_titel()
        self.assertTrue(voll)
        e = {"kreis": "Bund", "gesetzesnummer": next(k.split("|")[1] for k in voll), "titel": "x" * 100, "typ": "V", "dokumente": 2}
        t = gg.titel_voll(e, voll)
        self.assertFalse(t["gekuerzt"])
        self.assertGreater(len(t["titel"]), 0)
        e2 = {**e, "gesetzesnummer": "0"}
        self.assertEqual(gg.titel_voll(e2, voll), e2, "ohne vollen Titel bleibt der Eintrag unverändert")
        d = self.daten["kaufkraftausgleichszulagen"]
        self.assertFalse(any(z["gekuerzt"] for z in d["zeilen"]), "alle vollen Titel bekannt")
        self.assertFalse(any(len(z["titel"]) >= gg.TITEL_MAX and not z["gekuerzt"] for z in self.daten["notare"]["zeilen"]))


class VolleTitel(unittest.TestCase):
    """tools/gruppen_titel.py (offline: nur das Lesen der Antwort und der Cache, kein Abruf)."""

    def test_kurztitel_aus_antwort(self) -> None:
        import gruppen_titel as gt
        doc = {"Data": {"Metadaten": {"Bundesrecht": {"Kurztitel": "Festsetzung  von Hundertsätzen – April 2022 ",
                                                      "BrKons": {"Gesetzesnummer": "20011887"}}}}}
        self.assertEqual(gt.kurztitel(doc), ("20011887", "Festsetzung von Hundertsätzen – April 2022"))
        self.assertIsNone(gt.kurztitel({"Data": {"Metadaten": {"Landesrecht": {}}}}), "Landesrecht wird nicht gelesen")

    def test_cache_ohne_abruf(self) -> None:
        import tempfile
        import gruppen_titel as gt
        with tempfile.TemporaryDirectory() as t:
            f = Path(t) / "Wort-2026-01-01-001.json"
            f.write_text(json.dumps({"treffer": 1, "titel": [["1", "A"]]}), encoding="utf-8")
            self.assertEqual(gt.seite("Wort", "2026-01-01", 1, Path(t)), (1, [("1", "A")]))

    def test_datei_passt_zu_umfang(self) -> None:
        voll = gg.volle_titel()
        nr = {e["gesetzesnummer"]: e["titel"] for e in UMFANG["gesetze"] if e["kreis"] == "Bund"}
        for k, t in voll.items():
            kreis, n = k.split("|")
            self.assertEqual(kreis, "Bund")
            self.assertIn(n, nr, k)
            self.assertTrue(t.startswith(nr[n].strip()[:60].split("  ")[0].split(" ")[0]), k)
            self.assertEqual(t, gg.glatt(t), "keine doppelten Leerzeichen")
            self.assertGreaterEqual(len(t), len(" ".join(nr[n].split())) - 1, "der volle Titel ist nie kürzer als der gekürzte")


if __name__ == "__main__":
    unittest.main()
