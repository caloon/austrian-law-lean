#!/usr/bin/env python3
"""Offline-Tests für die Zählung der Umfangskarte (tools/umfang_karte.py, tools/gruppen_erfasst.py).

Läuft ohne Netzwerkzugriff und nur mit der Standardbibliothek (im Gate über verify/check_sources.sh):
    python3 verify/test_umfang_karte.py

Geprüft wird: dass der Leser die Instanzen der erzeugten `…Daten.lean` richtig liest (`nor`, `norGrad`, `bestimmungen`, nicht die
Dokumente der Rechtsgrundlagen); dass die Instanzen der formal erfassten Gruppen als im Modell zählen (synthetisch und an den echten
Daten); dass ein Dokument höchstens einmal zählt (Überschneidung mit `stand/`); dass Gruppen ohne Daten (nur Navigation) nichts zählen;
und dass Karte, Rangliste, Kartendaten und Gruppenseiten dieselbe Zahl führen.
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
import gruppen_erfasst as ge  # noqa: E402
import gruppen_formal  # noqa: E402
import stand_daten  # noqa: E402
import umfang_karte as uk  # noqa: E402

UMFANG = json.loads((ROOT / "site" / "umfang.json").read_text(encoding="utf-8"))

DATEI = '''/- erzeugt -/
import X

/-- Die Rechtsgrundlagen, kein Teil der Instanzen. -/
def belege : List Beleg := [
  { bgbl := ⟨BglTeil.alt, 146, 1946⟩, ausgabe := ⟨1946, 9, 10⟩, nor := "NOR99999999" },
]

def daten : List Verordnung := [
  { bgbl := ⟨BglTeil.ii, 18, 2000⟩,
    grundlagen := some [⟨"UniStG", "26", some 1, some ⟨BglTeil.i, 167, 1999⟩, Beleg.fassung "NOR12128762" (some true)⟩],
    gesetzesnummer := "20000355", nor := "NOR30000387", norGrad := some "NOR40003230" },
  { titel := "Notarstelle", organ := .jmvbl 5 1885,
    gesetzesnummer := "10001691", nor := "NOR11001713", bestimmungen := ["NOR40012584", "NOR40016162"],
    verordnet := none },
  { bgbl := ⟨BglTeil.ii, 19, 2000⟩,
    gesetzesnummer := "20000356", nor := "NOR30000388", norKopf := "NOR30005978" },
]
'''


def gesetz(nr: str, dokumente: int, kreis: str = "Bund", titel: str = "Verordnung A", typ: str = "V") -> dict:
    return {"kreis": kreis, "gesetzesnummer": nr, "titel": titel, "typ": typ, "dokumente": dokumente}


def norm(nr: str, dokumentnummer: str, kurz: str = "KURZ", land: str | None = None) -> dict:
    n = {"gesetzesnummer": nr, "dokumentnummer": dokumentnummer, "kurz": kurz}
    if land:
        n["land"] = land
    return n


def inst(gruppe: str, nr: str, *nors: str, kreis: str | None = "Bund") -> ge.Instanz:
    return ge.Instanz(gruppe, kreis, nr, frozenset(nors))


class Lesen(unittest.TestCase):
    def test_felder_der_instanzen(self) -> None:
        self.assertEqual(ge.lesen(DATEI), [
            ("20000355", frozenset({"NOR30000387", "NOR40003230"})),                      # nor, norGrad (some "…")
            ("10001691", frozenset({"NOR11001713", "NOR40012584", "NOR40016162"})),       # nor, bestimmungen (Liste)
            ("20000356", frozenset({"NOR30000388", "NOR30005978"})),                      # nor, norKopf
        ])

    def test_rechtsgrundlagen_zaehlen_nicht(self) -> None:
        alle = set().union(*(d for _, d in ge.lesen(DATEI)))
        self.assertNotIn("NOR12128762", alle, "Beleg.fassung einer Rechtsgrundlage ist kein Dokument der Instanz")
        self.assertNotIn("NOR99999999", alle, "Block ohne gesetzesnummer ist keine Instanz")

    def test_leere_datei(self) -> None:
        self.assertEqual(ge.lesen("def daten : List X := []\n"), [])


class Echt(unittest.TestCase):
    """Die echten Daten in `AustrianLawLean/Gruppen/`."""

    @classmethod
    def setUpClass(cls) -> None:
        cls.liste = ge.instanzen(ROOT)

    def test_jede_gruppe_mit_daten_ist_eingetragen(self) -> None:
        dateien = {p.name for p in (ROOT / "AustrianLawLean" / "Gruppen").glob("*Daten.lean")}
        self.assertEqual({Path(d).name for d in ge.dateien().values()}, dateien,
                         "jede erzeugte …Daten.lean gehört zu einer Gruppe in GRUPPEN (tools/gruppen_formal.py) und umgekehrt")
        self.assertEqual(set(ge.dateien()), set(gruppen_formal.GRUPPEN))

    def test_alle_instanzen_gelesen(self) -> None:
        """Unabhängig nachgezählt: ein Eintrag `gesetzesnummer :=` je Instanz, jede mit mindestens einem Dokument."""
        for gid, datei in ge.dateien().items():
            text = (ROOT / datei).read_text(encoding="utf-8")
            meine = [i for i in self.liste if i.gruppe == gid]
            self.assertEqual(len(meine), len(re.findall(r'\bgesetzesnummer := "\d+"', text)), gid)
            self.assertTrue(all(i.dokumente for i in meine), gid)
            self.assertGreater(len(meine), 0, gid)

    def test_dokumente_unabhaengig_nachgezaehlt(self) -> None:
        """Die Dokumentnummern aller `nor…`-Felder und `bestimmungen` der Datei, ohne Blockzerlegung gesammelt."""
        for gid, datei in ge.dateien().items():
            text = (ROOT / datei).read_text(encoding="utf-8")
            nors = re.findall(r'\bnor\w*\s*:=\s*(?:some\s+)?"(NOR\d+)"', text)
            for b in re.findall(r"bestimmungen\s*:=\s*\[([^\]]*)\]", text):
                nors += re.findall(r"NOR\d+", b)
            meine = [i for i in self.liste if i.gruppe == gid]
            self.assertEqual(sum(len(i.dokumente) for i in meine), len(set(nors)), gid)

    def test_rechtskreis_gefunden_und_ein_gesetz_eine_gruppe(self) -> None:
        self.assertEqual([i for i in self.liste if i.kreis is None], [], "jede Instanz steht in site/umfang.json")
        ge.je_gesetz(self.liste)  # wirft bei einer doppelten Vorschrift
        gruppen = {g["id"]: g for g in gg.laden(ROOT)}
        for i in self.liste:
            e = next(x for x in UMFANG["gesetze"] if x["kreis"] == i.kreis and x["gesetzesnummer"] == i.gesetzesnummer)
            self.assertTrue(gg.passt(gruppen[i.gruppe]["regel"], e), f"{i.gruppe}: {e['titel']}")

    def test_instanzen_sind_alle_mitglieder(self) -> None:
        """Eine formal erfasste Gruppe hat zu jedem Eintrag in `site/umfang.json` eine Instanz (sonst zählt ein Teil nicht)."""
        gruppen = {g["id"]: g for g in gg.laden(ROOT)}
        for gid in ge.dateien():
            soll = {(e["kreis"], e["gesetzesnummer"]) for e in UMFANG["gesetze"] if gg.passt(gruppen[gid]["regel"], e)}
            ist = {(i.kreis, i.gesetzesnummer) for i in self.liste if i.gruppe == gid}
            self.assertEqual(ist - soll, set(), f"{gid}: Instanz ohne Eintrag in der Gruppe")
            # Die Daten sind vom 16. 12. 2026, der Umfang vom 9. 12. 2026: Mitglieder ohne Instanz kann es nur geben, wenn der Umfang jünger ist.
            self.assertEqual(soll - ist, set(), f"{gid}: Mitglied ohne Instanz")


class Zaehlung(unittest.TestCase):
    """Die `Deckung` mit synthetischen Daten."""

    VORHANDEN = {("Bund", "1"), ("Bund", "2"), ("Bund", "3"), ("Wien", "1")}

    def test_instanz_zaehlt(self) -> None:
        dk = uk.Deckung({"normen": []}, self.VORHANDEN, [inst("g", "1", "NOR1", "NOR2")])
        self.assertEqual(dk.anzahl, {("Bund", "1"): 2})
        self.assertEqual(dk.aus_gruppe, {("Bund", "1"): 2})
        self.assertEqual(dk.gruppe, {("Bund", "1"): "g"})
        self.assertTrue(dk.nur_gruppe(("Bund", "1")))

    def test_kein_doppelzaehlen_mit_stand(self) -> None:
        stand = {"normen": [norm("1", "NOR1", "ABC"), norm("1", "NOR9", "ABC")]}
        dk = uk.Deckung(stand, self.VORHANDEN, [inst("g", "1", "NOR1", "NOR2")])
        self.assertEqual(dk.anzahl[("Bund", "1")], 3, "NOR1 steht in stand/ und in der Instanz: einmal; NOR9 und NOR2 je einmal")
        self.assertEqual(dk.aus_gruppe[("Bund", "1")], 1, "nur NOR2 zählt über die Gruppe")
        self.assertFalse(dk.nur_gruppe(("Bund", "1")))
        self.assertEqual(dk.namen[("Bund", "1")], "ABC")

    def test_gleiches_dokument_nur_stand(self) -> None:
        stand = {"normen": [norm("1", "NOR1"), norm("1", "NOR2")]}
        dk = uk.Deckung(stand, self.VORHANDEN, [inst("g", "1", "NOR1", "NOR2")])
        self.assertEqual(dk.anzahl[("Bund", "1")], 2)
        self.assertNotIn(("Bund", "1"), dk.aus_gruppe)
        self.assertEqual(dk.davon_gruppe(("Bund", "1"), 5), 0)

    def test_ohne_gruppen_wie_vorher(self) -> None:
        stand = {"normen": [norm("1", "NOR1"), norm("2", "NOR5"), norm("7", "NOR6")]}
        dk = uk.Deckung(stand, self.VORHANDEN, [])
        self.assertEqual(dk.anzahl, {("Bund", "1"): 1, ("Bund", "2"): 1})
        self.assertEqual((dk.anzahl, dk.namen, dk.ausserhalb), uk.abgedeckt(stand, self.VORHANDEN))
        self.assertEqual(dk.ausserhalb, 1, "Nr. 7 steht nicht im RIS")

    def test_rechtskreis_trennt(self) -> None:
        """Dieselbe Gesetzesnummer in zwei Rechtskreisen: die Instanz zählt nur im eigenen."""
        dk = uk.Deckung({"normen": []}, self.VORHANDEN, [inst("g", "1", "NOR1", kreis="Wien")])
        self.assertEqual(dk.anzahl, {("Wien", "1"): 1})

    def test_nicht_im_ris_zaehlt_nicht(self) -> None:
        dk = uk.Deckung({"normen": []}, self.VORHANDEN, [inst("g", "99", "NOR1"), inst("g", "1", "NOR2", kreis=None)])
        self.assertEqual(dk.anzahl, {})
        self.assertEqual(dk.gruppen_ohne_gesetz, 1)

    def test_deckel_bei_den_dokumenten_des_gesetzes(self) -> None:
        dk = uk.Deckung({"normen": []}, self.VORHANDEN, [inst("g", "1", "NOR1", "NOR2", "NOR3")])
        self.assertEqual(dk.im_modell(("Bund", "1"), 2), 2)
        self.assertEqual(dk.davon_gruppe(("Bund", "1"), 2), 2)

    def test_gruppe_ohne_daten_zaehlt_nichts(self) -> None:
        """Nur Navigation: keine Instanz, also kein Eintrag (die Gesetzesnummer 3 gehört zu einer solchen Gruppe)."""
        dk = uk.Deckung({"normen": []}, self.VORHANDEN, [inst("g", "1", "NOR1")])
        self.assertNotIn(("Bund", "3"), dk.anzahl)


def umfang_klein() -> dict:
    return {"stand": "2026-12-09", "gesetze": [gesetz("1", 4), gesetz("2", 2), gesetz("3", 1), gesetz("1", 10, "Wien", "Wiener Gesetz", "Gesetz")]}


class Ausgabe(unittest.TestCase):
    def test_karte_daten_und_summe(self) -> None:
        stand = {"normen": [norm("1", "NOR1", "ABC")]}
        gruppen = [inst("g", "1", "NOR1", "NOR2"), inst("g", "2", "NOR5", "NOR6")]
        d = uk.karte_daten(umfang_klein(), stand, None, gruppen)
        zeilen = {(z[0], z[1]): z for z in d["gesetze"]}
        self.assertEqual(zeilen[("Bund", "1")][3:], [4, 2, "ABC", 1], "NOR1 einmal, NOR2 über die Gruppe")
        self.assertEqual(zeilen[("Bund", "2")][3:], [2, 2, "", 2], "nur über die Gruppe")
        self.assertEqual(zeilen[("Bund", "3")][3:], [1, 0, "", 0], "nicht erfasst")
        self.assertEqual(zeilen[("Wien", "1")][3:], [10, 0, "", 0], "anderer Rechtskreis")
        self.assertTrue(all(len(z) == 7 for z in d["gesetze"]))
        self.assertEqual(sum(z[4] for z in d["gesetze"]), 4)

    def test_svg_zahlen_und_rand(self) -> None:
        stand = {"normen": [norm("1", "NOR1", "ABC")]}
        gruppen = [inst("g", "1", "NOR1", "NOR2"), inst("g", "2", "NOR5", "NOR6")]
        svg = uk.zeichnen(umfang_klein(), stand, gruppen)
        self.assertIn("Im Modell: 4 von 17 Dokumenten", svg)
        self.assertIn("in 2 von 4 Gesetzen", svg)
        self.assertIn("darunter 3 Dokumente in 2 Vorschriften formal erfasster Gruppen", svg)
        self.assertEqual(svg.count('class="m q"'), 1, "gestrichelt nur, wo alles über die Gruppe zählt (Nr. 2), nicht bei Nr. 1 mit stand/")
        self.assertIn('class="m"', svg)
        ohne = uk.zeichnen(umfang_klein(), stand, [])
        self.assertIn("Im Modell: 1 von 17 Dokumenten", ohne)
        self.assertNotIn('class="m q"', ohne)

    def test_rangliste_mit_gruppe(self) -> None:
        stand = {"normen": [norm("1", "NOR1", "ABC")]}
        html = uk.rangliste_html(umfang_klein(), stand, mindest=1, gruppen=[inst("g", "2", "NOR5", "NOR6")])
        self.assertIn("2 von 2", html)          # die Gruppe, ohne Kürzel mit dem Titel
        self.assertIn("Verordnung A", html)
        self.assertIn("1 von 4", html)


class Gruppenseiten(unittest.TestCase):
    """Die Gruppenseiten zählen wie die Karte."""

    @classmethod
    def setUpClass(cls) -> None:
        cls.daten = {d["id"]: d for d in gg.alle_daten(ROOT)}
        cls.liste = ge.instanzen(ROOT)
        stand = stand_daten.laden(ROOT)
        vorhanden = {(g["kreis"], g["gesetzesnummer"]) for g in UMFANG["gesetze"]}
        cls.dk = uk.Deckung(stand, vorhanden, cls.liste)
        cls.dk_ohne = uk.Deckung(stand, vorhanden, [])

    def test_formal_erfasste_gruppen_zaehlen_alle_instanzen(self) -> None:
        for gid in ge.dateien():
            d = self.daten[gid]
            meine = [i for i in self.liste if i.gruppe == gid]
            self.assertTrue(d["formal"], gid)
            self.assertEqual(d["im_modell"], len(meine), gid)
            self.assertEqual(d["dokumente_modell"], sum(len(i.dokumente) for i in meine), gid)
            self.assertTrue(all(z["modell"] and z["gruppe"] and z["x"] > 0 for z in d["zeilen"]), gid)
            self.assertLessEqual(d["dokumente_modell"], d["dokumente"], gid)

    def test_navigation_zaehlt_nicht(self) -> None:
        nur_navigation = [d for i, d in self.daten.items() if i not in ge.dateien()]
        self.assertTrue(nur_navigation, "es gibt Gruppen, die nur Navigation sind")
        for d in nur_navigation:
            self.assertFalse(d["formal"], d["id"])
            self.assertIsNone(d["datei"], d["id"])
            self.assertEqual(d["dokumente_modell"], 0, d["id"])
            self.assertEqual(d["im_modell"], 0, d["id"])
            self.assertFalse(any(z["gruppe"] for z in d["zeilen"]), d["id"])

    def test_nichts_zaehlt_doppelt(self) -> None:
        """Karte mit Gruppen = Karte nur mit `stand/` + Dokumente der Instanzen, die `stand/` nicht schon nennt (Mengenvereinigung)."""
        stand = stand_daten.laden(ROOT)
        stand_docs: dict[tuple[str, str], set[str]] = {}
        for n in stand["normen"]:
            stand_docs.setdefault((n.get("land") or "Bund", n["gesetzesnummer"]), set()).add(n["dokumentnummer"])
        soll = 0
        for g in UMFANG["gesetze"]:
            k = (g["kreis"], g["gesetzesnummer"])
            docs = set(stand_docs.get(k, set()))
            for i in self.liste:
                if (i.kreis, i.gesetzesnummer) == k:
                    docs |= i.dokumente
            soll += min(len(docs), g["dokumente"])
        ist = sum(self.dk.im_modell((g["kreis"], g["gesetzesnummer"]), g["dokumente"]) for g in UMFANG["gesetze"])
        self.assertEqual(ist, soll)
        vorher = sum(self.dk_ohne.im_modell((g["kreis"], g["gesetzesnummer"]), g["dokumente"]) for g in UMFANG["gesetze"])
        self.assertEqual(ist - vorher, sum(min(self.dk.aus_gruppe.get((g["kreis"], g["gesetzesnummer"]), 0), g["dokumente"])
                                           for g in UMFANG["gesetze"]))
        self.assertGreater(ist, vorher)

    def test_uebersicht_summen(self) -> None:
        zeilen, gruppiert = gg.uebersicht(ROOT)
        for z in zeilen:
            d = self.daten[z["id"]]
            self.assertEqual(z["formal"], d["formal"])
            self.assertEqual(z["modell_x"], d["dokumente_modell"], z["id"])
            self.assertEqual(z["modell_n"], d["im_modell"], z["id"])
            self.assertLessEqual(z["zusatz_n"], z["modell_n"])
        # die formal erfassten Gruppen haben keinen Eintrag mit Lean-Modul: alles steht nur in der Gruppe
        for z in zeilen:
            if z["formal"]:
                self.assertEqual(z["zusatz_n"], z["modell_n"], z["id"])
                self.assertEqual(z["zusatz_x"], z["modell_x"], z["id"])

    def test_seite_aller_gesetze(self) -> None:
        import gesetze_seite as gs
        _, seiten, zahlen = gs.baue(ROOT)
        alle = next(s["md"] for s in seiten if s["rel_url"] == "gesetze/alle.html")
        self.assertIn("Vorschriften formal erfasster Gruppen", alle)
        for g in zahlen["alle_daten"]["gruppen"]:
            if g["formal"]:
                self.assertIn(f"davon {gs.zahl(g['modell_x'])} im Modell (formal erfasst)", alle)


if __name__ == "__main__":
    unittest.main()
