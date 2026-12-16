#!/usr/bin/env python3
"""Gruppen gleichartiger kleiner Gesetze und Verordnungen: Zuordnung und Daten für die Seiten `gesetze/gruppen.html` und
`gesetze/gruppen/<id>.html` (Bau mit Astro, `web/src/pages/gesetze/gruppen*`).

Die Gruppen stehen in `site/gesetzesgruppen.json` (Name, Beschreibung, Regel, optional Karte). `zuordnen` ordnet jeden Eintrag
aus `site/umfang.json` **höchstens einer** Gruppe zu (passt ein Eintrag auf zwei Regeln, bricht der Bau ab). Gruppiert wird nur
für die Darstellung: Die Gesamtzahlen in `site/umfang.json`, die Umfangskarte und die Zählungen ändern sich nicht, und ein
Gesetz mit Lean-Modulen (Rechtsstand `stand/`) bleibt immer auch einzeln in den Listen (AGENTS.md 3b: Listen nur nach einer logischen
Regel teilen, nie nach Länge).

Karten (nur für Gruppen mit räumlichem Bezug): Orte aus dem Titel werden über die Gemeinden von Statistik Austria
(`site/gruppen-geo.json`, `tools/gruppen_geo.py`, CC BY 4.0) einer Gemeinde und damit einem Bundesland zugeordnet. Was nicht
eindeutig ist, wird nicht geraten, sondern als „nicht zugeordnet“ aufgeführt.

    python3 tools/gesetzesgruppen.py              # Übersicht: Gruppen, Einträge, Dokumente, nicht zugeordnete Orte
    python3 tools/gesetzesgruppen.py --daten DIR  # schreibt DIR/gruppen/<id>.json (das macht `site/build.py --daten`)

Nur Standardbibliothek.
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RIS_GESETZ = "https://www.ris.bka.gv.at/GeltendeFassung.wxe?Abfrage={kreis}&Gesetzesnummer={nr}"
LAND_KREIS = {"Bund": "Bundesnormen", "Burgenland": "LrBgld", "Kärnten": "LrK", "Niederösterreich": "LrNO",
              "Oberösterreich": "LrOO", "Salzburg": "LrSbg", "Steiermark": "LrStmk", "Tirol": "LrT", "Vorarlberg": "LrVbg",
              "Wien": "LrW"}
TITEL_MAX = 100  # so lang ist der Kurztitel in site/umfang.json höchstens; längere sind abgeschnitten (tools/ris_umfang.py)
STUFEN = 5       # Farbstufen der Karte

# Amtssitze, die heute keine eigene Gemeinde mehr sind (Gemeindezusammenlegungen): Ort → Gemeinde (Stand 1. 1. 2026).
# Nur eindeutige Fälle; Quelle: Gemeindeverzeichnis von Statistik Austria (Ortschaften der Gemeinde).
# Dazu Kurzformen in Titeln, deren Gemeinde eindeutig ist (amtlicher Name der Gemeinde rechts).
ORT_GEMEINDE = {
    "Oberzeiring": "Pölstal",
    "Klagenfurt": "Klagenfurt am Wörthersee",
    "Braunau": "Braunau am Inn",
    "Tulln": "Tulln an der Donau",
    "Wr. Neustadt": "Wiener Neustadt",
}


# --- Regeln und Zuordnung -------------------------------------------------------------------------------------------------


def laden(root: Path = ROOT) -> list[dict]:
    gruppen = json.loads((root / "site" / "gesetzesgruppen.json").read_text(encoding="utf-8"))["gruppen"]
    ids = [g["id"] for g in gruppen]
    if len(set(ids)) != len(ids) or not all(re.fullmatch(r"[a-z0-9-]+", i) for i in ids):
        raise ValueError(f"Gruppen-IDs müssen eindeutig sein und aus a-z, 0-9, - bestehen: {ids}")
    for g in gruppen:
        re.compile(g["regel"].get("titel", ""))
    return gruppen


def passt(regel: dict, eintrag: dict) -> bool:
    """Passt ein Eintrag aus `site/umfang.json` (kreis, gesetzesnummer, titel, typ) auf die Regel einer Gruppe?"""
    schluessel = [eintrag["kreis"], eintrag["gesetzesnummer"]]
    if schluessel in regel.get("liste", []):
        return True
    if "titel" not in regel or eintrag["gesetzesnummer"] in regel.get("ohne", []):
        return False
    if "typ" in regel and eintrag["typ"] not in regel["typ"]:
        return False
    if "kreis" in regel and eintrag["kreis"] not in regel["kreis"]:
        return False
    return re.search(regel["titel"], eintrag["titel"] or "") is not None


def zuordnen(gesetze: list[dict], gruppen: list[dict]) -> dict[tuple[str, str], str]:
    """(Rechtskreis, Gesetzesnummer) → ID der Gruppe; jeder Eintrag höchstens einer Gruppe, sonst `ValueError`."""
    aus: dict[tuple[str, str], str] = {}
    doppelt = []
    for e in gesetze:
        treffer = [g["id"] for g in gruppen if passt(g["regel"], e)]
        if len(treffer) > 1:
            doppelt.append(f'{e["kreis"]} {e["gesetzesnummer"]} „{e["titel"]}“: {", ".join(treffer)}')
        elif treffer:
            aus[(e["kreis"], e["gesetzesnummer"])] = treffer[0]
    if doppelt:
        raise ValueError("Einträge in mehr als einer Gruppe (site/gesetzesgruppen.json): " + "; ".join(doppelt[:5]))
    return aus


def im_modell(stand: dict) -> set[tuple[str, str]]:
    """Gesetze, zu denen ein Lean-Modul etwas zitiert (Rechtsstand `stand/`, Feld `dateien`): Sie bleiben immer auch einzeln gelistet."""
    return {(n.get("land") or "Bund", n["gesetzesnummer"]) for n in stand["normen"] if n.get("dateien")}


# --- Orte aus Titeln ------------------------------------------------------------------------------------------------------

_WIEN_STRICH = re.compile(r"^Wien\s*[–-]\s*")
_ROEMISCH = re.compile(r"\s+[IVX]+$")
_ART = (("Errichtung", "Errichtung"), ("Verlegung", "Verlegung"), ("Auflassung", "Auflassung"), ("Sprengel", "Sprengel"),
        ("Bewerbung", "Verfahren"), ("Besetzung", "Verfahren"))
_KLAUSEL = re.compile(r"^(?:einer|eines|je|zwei|drei|von|der|des|Auflassung|Verlegung|Errichtung)\b")


def notar_art(titel: str) -> str:
    arten = [name for wort, name in _ART if wort in titel]
    return ", ".join(dict.fromkeys(arten)) or "sonstige"


def ort_normal(ort: str) -> str:
    ort = re.sub(r"^der (?:Stadt|Landeshauptstadt|Statutarstadt) ", "", ort.strip())
    ort = _WIEN_STRICH.sub("Wien-", ort)
    return _ROEMISCH.sub("", ort).strip()


def notar_orte(titel: str) -> tuple[list[str], bool]:
    """Die Orte, die der Titel einer Notarstellen-Verordnung nennt (Amtssitze; bei Verlegungen beide), und ob der letzte Ort
    wegen eines abgeschnittenen Titels unsicher ist. Nennt der Titel keinen Ort (Verfahren, Sprengel), ist die Liste leer."""
    gekuerzt = len(titel) >= TITEL_MAX
    if "Sprengel" in titel or "Bewerbung" in titel or "Besetzung" in titel:
        return [], False
    orte: list[str] = []
    belegt = 0  # bis hierher gehört der Titel schon zu einem gefundenen Ort („Hall in Tirol“ ist ein Ort, nicht „Tirol“)
    # „… Notarstelle in X“, „… Notarstelle X nach Y“, „von X nach Y“, „in der Stadt X“; Listen „X, Y und Z“, „in X und in Y“
    for m in re.finditer(r"(?=\b(?:in|nach|von|Notarstelle)\s+(?!in\b|von\b|nach\b)(.+?)(?:\s+nach\s|$))", titel):
        if m.start() < belegt:
            continue
        pos = m.start(1)
        rest = m.group(1)
        vorsatz = re.match(r"der (?:Stadt|Landeshauptstadt|Statutarstadt) ", rest)
        if vorsatz:
            pos += vorsatz.end()
            rest = rest[vorsatz.end():]
        for teil_m in re.finditer(r"(.+?)(?:,\s*|\s+und\s+(?:in\s+)?|$)", rest):
            teil = teil_m.group(1)
            if not teil or _KLAUSEL.match(teil) or not teil[0].isupper():
                break  # „… und einer zweiten Notarstelle in Y“: der Rest ist eine neue Klausel mit eigenem „in“
            orte.append(ort_normal(teil))
            belegt = pos + teil_m.end(1)
    return list(dict.fromkeys(orte)), gekuerzt


class Orte:
    """Ort → Gemeinde, Bundesland und Punkt der Karte aus `site/gruppen-geo.json`."""

    def __init__(self, geo: dict) -> None:
        self.geo = geo
        self.ziffer = geo["land_nach_ziffer"]
        self.mitte = {l["name"]: l["mitte"] for l in geo["laender"]}

    def suchen(self, ort: str, land: str | None = None) -> tuple[dict | None, str]:
        """Ergebnis: ({gemeinde, land, x, y} oder None, Grund). `land` schränkt die Suche auf ein Bundesland ein."""
        if ort == "Wien" and land in (None, "Wien"):
            x, y = self.mitte["Wien"]
            return {"gemeinde": "Wien", "land": "Wien", "x": x, "y": y}, ""
        name = ORT_GEMEINDE.get(ort, ort)
        kandidaten = []
        varianten = [name, name.replace("Sankt ", "St. "), name.replace("St. ", "Sankt "), name.replace("-", " "),
                     name.replace(" ", "-")]
        for n in dict.fromkeys(varianten):
            kandidaten += [(n, *t) for t in self.geo["gemeinden"].get(n, [])]
        if land is not None:
            kandidaten = [k for k in kandidaten if self.ziffer[k[1][0]] == land]
        if not kandidaten:
            return None, "keine Gemeinde dieses Namens" + (f" in {land}" if land else "")
        if len(kandidaten) > 1:
            return None, "mehrere Gemeinden dieses Namens: " + ", ".join(f"{k[0]} ({self.ziffer[k[1][0]]})" for k in kandidaten)
        n, gkz, x, y = kandidaten[0]
        return {"gemeinde": n, "land": self.ziffer[gkz[0]], "x": x, "y": y}, ""

    def ergaenzen(self, praefix: str) -> str | None:
        """Der volle Name zu einem abgeschnittenen Ort („Wien-Simm“ → „Wien-Simmering“), wenn genau eine Gemeinde (oder ein
        Wiener Bezirk) so beginnt und das Bruchstück lang genug ist (mindestens vier Buchstaben, bei Wien nach dem Strich drei);
        sonst None. Nur für Titel, die der Datensatz nach `TITEL_MAX` Zeichen abschneidet."""
        kern = praefix[5:] if praefix.startswith("Wien-") else praefix
        if len(kern.strip()) < (3 if praefix.startswith("Wien-") else 4):
            return None
        treffer = [n for n in self.geo["gemeinden"] if n.startswith(praefix)]
        return treffer[0] if len(treffer) == 1 else None


# --- Daten der Seiten -----------------------------------------------------------------------------------------------------


def ris_link(e: dict) -> str:
    return RIS_GESETZ.format(kreis=LAND_KREIS[e["kreis"]], nr=e["gesetzesnummer"])


def zahl(n: int) -> str:
    return f"{n:,}".replace(",", " ") if n >= 10000 else str(n)


def stufe(n: int, hoechst: int) -> int:
    """Farbstufe 1..STUFEN (0 = keine) für `n` bei höchstens `hoechst`; gleich breite Stufen, damit die Legende lesbar bleibt."""
    if n <= 0 or hoechst <= 0:
        return 0
    return min(STUFEN, 1 + (n - 1) * STUFEN // hoechst)


def stufen_grenzen(hoechst: int) -> list[str]:
    """Beschriftung der Farbstufen, z. B. „1–12“."""
    aus = []
    for s in range(1, STUFEN + 1):
        werte = [n for n in range(1, hoechst + 1) if stufe(n, hoechst) == s]
        if werte:
            aus.append(f"{werte[0]}–{werte[-1]}" if werte[0] != werte[-1] else str(werte[0]))
        else:
            aus.append("")
    return aus


def karte_daten(geo: dict, zeilen: list[dict]) -> dict:
    """Bundesländer (Zahl der Einträge, die einen Ort im Land nennen) und Orte (Zahl der Einträge je Ort) mit den Zeilen."""
    je_land: dict[str, list[int]] = {}
    je_ort: dict[tuple[str, str], dict] = {}
    wien = next(l["mitte"] for l in geo["laender"] if l["name"] == "Wien")
    for i, z in enumerate(zeilen):
        for o in z["orte"]:
            if o["land"] is None:
                continue
            je_land.setdefault(o["land"], [])
            if i not in je_land[o["land"]]:
                je_land[o["land"]].append(i)
            # Wien als ein Punkt (die Bezirke lägen auf der Karte übereinander); die Bezirke stehen in der Tabelle
            name, x, y = (("Wien", *wien) if o["land"] == "Wien" else (o["gemeinde"], o["x"], o["y"]))
            p = je_ort.setdefault((o["land"], name), {"name": name, "land": o["land"], "x": x, "y": y, "zeilen": []})
            if i not in p["zeilen"]:
                p["zeilen"].append(i)
    hoechst = max((len(v) for v in je_land.values()), default=0)
    laender = [{"name": l["name"], "d": l["d"], "mitte": l["mitte"], "n": len(je_land.get(l["name"], [])),
                "stufe": stufe(len(je_land.get(l["name"], [])), hoechst), "zeilen": je_land.get(l["name"], [])}
               for l in geo["laender"]]
    orte = sorted(je_ort.values(), key=lambda p: (-len(p["zeilen"]), p["name"]))
    return {"breite": geo["breite"], "hoehe": geo["hoehe"], "laender": laender,
            "orte": [{**p, "n": len(p["zeilen"])} for p in orte], "stufen": stufen_grenzen(hoechst),
            "quelle": geo["quelle"], "lizenz": geo["lizenz"], "lizenz_url": geo["lizenz_url"], "meta_url": geo["meta_url"]}


def gruppe_daten(g: dict, mitglieder: list[dict], modell: set[tuple[str, str]], umfang: dict[tuple[str, str], dict],
                 orte: Orte | None) -> dict:
    zeilen = []
    nicht_zugeordnet = []
    for e in sorted(mitglieder, key=lambda e: (e["kreis"] != "Bund", e["kreis"], e["titel"].casefold(), e["gesetzesnummer"])):
        z = {"titel": e["titel"], "href": ris_link(e), "kreis": e["kreis"], "typ": e["typ"], "nr": e["gesetzesnummer"],
             "dokumente": e["dokumente"], "gekuerzt": len(e["titel"]) >= TITEL_MAX,
             "modell": (e["kreis"], e["gesetzesnummer"]) in modell, "art": None, "orte": []}
        if g["karte"] == "notare":
            z["art"] = notar_art(e["titel"])
            namen, gekuerzt = notar_orte(e["titel"])
            if not namen:
                nicht_zugeordnet.append({"zeile": len(zeilen), "ort": None, "grund": "nennt keinen Ort (Verfahren oder Sprengel)"})
            for k, name in enumerate(namen):
                if gekuerzt and k == len(namen) - 1:
                    voll = orte.ergaenzen(name) if orte else None
                    if voll is None:
                        gefunden, grund = None, "Titel im Datensatz nach 100 Zeichen abgeschnitten, Ort unvollständig"
                    else:  # eindeutig ergänzt; der Titel bleibt gekürzt, der Ort steht mit vollem Namen in der Tabelle
                        name = voll
                        gefunden, grund = orte.suchen(name)
                else:
                    gefunden, grund = orte.suchen(name) if orte else (None, "keine Geodaten")
                z["orte"].append({"name": name, **(gefunden or {"gemeinde": None, "land": None, "x": None, "y": None})})
                if gefunden is None:
                    nicht_zugeordnet.append({"zeile": len(zeilen), "ort": name, "grund": grund})
        elif g["karte"] == "gemeinden":
            m = re.search(g["ort_muster"], e["titel"])
            name = m.group(1).strip() if m else None
            gefunden, grund = (orte.suchen(name, g.get("ort_land")) if orte and name else (None, "kein Ort im Titel"))
            if z["gekuerzt"]:
                gefunden, grund = None, "Titel im Datensatz nach 100 Zeichen abgeschnitten"
            z["orte"].append({"name": name, **(gefunden or {"gemeinde": None, "land": None, "x": None, "y": None})})
            if gefunden is None:
                nicht_zugeordnet.append({"zeile": len(zeilen), "ort": name, "grund": grund})
        zeilen.append(z)
    rechtsgrundlagen = [{"titel": umfang[(k, nr)]["titel"], "href": ris_link(umfang[(k, nr)])}
                        for k, nr in g.get("rechtsgrundlagen", []) if (k, nr) in umfang]
    daten = {"id": g["id"], "pfad": f"gesetze/gruppen/{g['id']}.html", "name": g["name"], "einheit": g["einheit"],
             "beschreibung": g["beschreibung"], "regel": g["regel_text"], "n": len(zeilen),
             "dokumente": sum(z["dokumente"] for z in zeilen), "im_modell": sum(z["modell"] for z in zeilen),
             "kreise": sorted({z["kreis"] for z in zeilen}), "rechtsgrundlagen": rechtsgrundlagen,
             "art": g["karte"], "zeilen": zeilen, "nicht_zugeordnet": nicht_zugeordnet, "karte": None}
    if g["karte"] and orte is not None:
        daten["karte"] = karte_daten(orte.geo, zeilen)
    return daten


def _stand(root: Path) -> dict:
    """Der Rechtsstand (`stand/`, je Gesetz eine Datei) als ein Objekt, über tools/stand_daten.py."""
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import stand_daten

    return stand_daten.laden(root)


def alle_daten(root: Path = ROOT) -> list[dict]:
    """Je Gruppe die Daten ihrer Seite (Schema: `gruppen` in web/src/content.config.ts)."""
    gruppen = laden(root)
    umfang_datei = json.loads((root / "site" / "umfang.json").read_text(encoding="utf-8"))
    umfang_liste = umfang_datei["gesetze"]
    stand = _stand(root)
    zu = zuordnen(umfang_liste, gruppen)
    modell = im_modell(stand)
    umfang = {(e["kreis"], e["gesetzesnummer"]): e for e in umfang_liste}
    geo_datei = root / "site" / "gruppen-geo.json"
    orte = Orte(json.loads(geo_datei.read_text(encoding="utf-8"))) if geo_datei.exists() else None
    aus = []
    for g in gruppen:
        mitglieder = [e for e in umfang_liste if zu.get((e["kreis"], e["gesetzesnummer"])) == g["id"]]
        if not mitglieder:
            raise ValueError(f"Gruppe {g['id']} (site/gesetzesgruppen.json) hat keinen Eintrag in site/umfang.json")
        aus.append({**gruppe_daten(g, mitglieder, modell, umfang, orte), "stand": umfang_datei["stand"]})
    return aus


def uebersicht(root: Path = ROOT) -> tuple[list[dict], set[tuple[str, str]]]:
    """Für die Liste aller Gesetze: je Gruppe eine Zeile (Name, Seite, Zahl der Einträge und Dokumente) und die Schlüssel
    (Rechtskreis, Gesetzesnummer), die dort nicht mehr einzeln stehen (gruppiert und ohne Lean-Modul)."""
    gruppen = laden(root)
    umfang_liste = json.loads((root / "site" / "umfang.json").read_text(encoding="utf-8"))["gesetze"]
    modell = im_modell(_stand(root))
    zu = zuordnen(umfang_liste, gruppen)
    zeilen = []
    for g in gruppen:
        m = [e for e in umfang_liste if zu.get((e["kreis"], e["gesetzesnummer"])) == g["id"]]
        zeilen.append({"id": g["id"], "name": g["name"], "href": f"gesetze/gruppen/{g['id']}.html", "n": len(m),
                       "einheit": g["einheit"][1] if len(m) != 1 else g["einheit"][0],
                       "dokumente": sum(e["dokumente"] for e in m)})
    return zeilen, {k for k in zu if k not in modell}


def daten_schreiben(ziel: Path, root: Path = ROOT) -> list[dict]:
    """Schreibt `ziel/gruppen/<id>.json` für den Bau mit Astro (aufgerufen von `site/build.py --daten`)."""
    daten = alle_daten(root)
    (ziel / "gruppen").mkdir(parents=True, exist_ok=True)
    for d in daten:
        (ziel / "gruppen" / f"{d['id']}.json").write_text(json.dumps(d, ensure_ascii=False, separators=(",", ":")),
                                                          encoding="utf-8")
    return daten


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--daten", type=Path, default=None, help="schreibt DIR/gruppen/<id>.json")
    a = ap.parse_args()
    try:
        daten = daten_schreiben(a.daten) if a.daten else alle_daten()
    except ValueError as exc:
        print(f"FEHLER: {exc}", file=sys.stderr)
        return 1
    for d in daten:
        print(f"{d['id']:28} {d['n']:4} {d['einheit'][1]:15} {d['dokumente']:5} Dokumente, im Modell {d['im_modell']}"
              + (f", nicht zugeordnet {len(d['nicht_zugeordnet'])}" if d["art"] else ""))
        for nz in d["nicht_zugeordnet"]:
            print(f"    {d['zeilen'][nz['zeile']]['titel']!r}: {nz['ort']!r} – {nz['grund']}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
