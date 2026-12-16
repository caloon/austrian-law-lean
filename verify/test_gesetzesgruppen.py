#!/usr/bin/env python3
"""Offline-Tests für die Gruppen kleiner Gesetze (tools/gesetzesgruppen.py, site/gesetzesgruppen.json, site/gruppen-geo.json).

Läuft ohne Netzwerkzugriff und nur mit der Standardbibliothek (im Gate über verify/check_sources.sh):
    python3 verify/test_gesetzesgruppen.py

Geprüft wird: die Regel einer Gruppe (Titelmuster, Typ, Rechtskreis, Ausnahmen, Liste); dass jeder Eintrag aus
`site/umfang.json` höchstens einer Gruppe angehört und eine doppelte Zuordnung den Bau abbricht; die Zählungen der Seiten
gegen `site/umfang.json` (unabhängig nachgezählt) und dass die Summen der Umfangskarte gleich bleiben; dass Gesetze mit
Lean-Modulen in der Liste aller Gesetze einzeln bleiben; die Orte aus den Titeln der Notarstellen-Verordnungen und ihre
Zuordnung zu Gemeinde und Bundesland (Wiener Bezirke zu Wien, nichts geraten); und die Karte (Stufen, Zahlen je Land).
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
        """Die Gruppen ändern nichts an der Gesamtzahl der Dokumente (Umfangskarte, site/umfang.json)."""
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
        _, _, seiten, zahlen = gs.baue(ROOT)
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


if __name__ == "__main__":
    unittest.main()
