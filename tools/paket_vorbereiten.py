#!/usr/bin/env python3
"""Bereitet ein Formalisierungspaket vor: Text mit Stellenschlüsseln, Rechtsprechung, Kopf-Skelette, Namensprüfung.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/paket_vorbereiten.py <nr> --pakete PAKETE.json --aus VERZEICHNIS [--ohne-rechtsprechung]
        [--gesetz ABGB] [--offenes-recht]

`PAKETE.json` ist eine Liste von Paketen `{"nr": 21, "dokumente": [["§ 421", "NOR…"], …]}`. Geschrieben wird nach
`VERZEICHNIS/<nr>/`:

* `stellen.md`: je Paragraph Überschrift, Dokumentnummer, Stand in `stand.json` (schon erfasst in …) und der Text
  Stelle für Stelle mit Schlüssel (`tools/saetze.py`); `stellen.json` dasselbe maschinenlesbar.
* `rechtsprechung.md`: je Paragraph die Trefferzahl im RIS (Justiz) und die ersten zehn Treffer mit Rechtssatznummer,
  ECLI, Geschäftszahl, Datum und Text (über `tools/rechtsprechung.py`, mindestens 1 s Pause je Abfrage; schon
  gespeicherte Abfragen werden nicht wiederholt).
* `module/<Name>.kopf.lean`: Vorschlag je Modul (Paragraphen nach den Überschriften des RIS gruppiert): Kopf mit Titel,
  Fassung, wörtlichen Zitaten aus dem Zwischenspeicher, Rechtsprechung mit Marker `UNGELESEN` je Rechtssatz und je Stelle
  eine Zeile `@nicht-modelliert <Schlüssel>: ZUORDNEN`. Beide Marker meldet `tools/hinweise.py` als Fehler, bis der
  Agent jeden Rechtssatz gelesen und eingeordnet und jede Stelle zugeordnet hat (`@key` an der Definition oder eine echte
  Begründung). Das Skelett ist eine Hilfe, kein Zwang: Gruppierung, Namen und Modell bestimmt der Agent.
* `namen.md`: geplante Modulnamen gegen vorhandene Module (Arbeitsverzeichnis, alle lokalen Branches, alle Worktrees).

Die Übergabedatei schreibt der Agent am Ende selbst: `python3 tools/integrieren.py --uebergabe-schreiben
uebergaben/<Gesetz>-<nr>.json` (aus dem Unterschied der gemeinsamen Dateien zur Basis).

Ohne Netz läuft alles außer der Rechtsprechung (`--ohne-rechtsprechung`); der Gesetzestext kommt aus dem Zwischenspeicher
(`python3 tools/saetze.py <NOR> --holen` holt ein fehlendes Dokument).
"""

from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
import unicodedata
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import saetze  # noqa: E402

ROOT = saetze.ROOT


def _ascii(s: str) -> str:
    s = s.replace("ä", "ae").replace("ö", "oe").replace("ü", "ue").replace("Ä", "Ae").replace("Ö", "Oe") \
        .replace("Ü", "Ue").replace("ß", "ss")
    return unicodedata.normalize("NFKD", s).encode("ascii", "ignore").decode()


def modulname(ueberschrift: str) -> str:
    woerter = re.findall(r"[A-Za-zÄÖÜäöüß]+", re.sub(r"^[a-z]\)\s*|^\d+\.\s*", "", ueberschrift))
    stop = {"und", "der", "die", "das", "des", "den", "dem", "von", "vom", "zu", "zur", "zum", "im", "in", "an", "auf",
            "bei", "mit", "oder", "über", "ueber", "für", "fuer", "eines", "einer", "einem", "ein", "eine", "als", "wie"}
    teile = [_ascii(w)[:1].upper() + _ascii(w)[1:] for w in woerter if w.lower() not in stop]
    return "".join(teile[:3]) or "Modul"


def ueberschriften(gesnr: str, bezeichnung: str) -> list[str]:
    g = saetze._gf(gesnr)
    if not g:
        return []
    t = saetze._GF_CACHE.setdefault(str(g), g.read_text(encoding="utf-8", errors="replace"))
    nummer = bezeichnung.split()[-1]
    m = re.search(r'<h2 class="onlyScreenreader">\s*&#167;\s*' + re.escape(nummer) + r"\s*</h2>", t)
    if not m:
        return []
    j = t.find('<div class="documentContent">', m.end())
    block = t[m.end(): j if j > 0 else len(t)]
    return [saetze._rein(re.sub(r"<[^>]+>", " ", x)) for x in re.findall(r'<h4 class="Ueberschr[^"]*"[^>]*>(.*?)</h4>', block, re.S)]


def vorhandene_module(gesetz_dir: str) -> dict[str, set[str]]:
    """Modulname -> Fundorte (Arbeitsverzeichnis, Branches, Worktrees)."""
    aus: dict[str, set[str]] = {}
    for f in (ROOT / "AustrianLawLean" / gesetz_dir).glob("*.lean"):
        aus.setdefault(f.stem, set()).add("Arbeitsverzeichnis")
    try:
        refs = subprocess.run(["git", "for-each-ref", "--format=%(refname:short)", "refs/heads", "refs/remotes"], cwd=ROOT,
                              capture_output=True, text=True, timeout=30).stdout.split()
        for r in refs:
            out = subprocess.run(["git", "ls-tree", "--name-only", f"{r}:AustrianLawLean/{gesetz_dir}"], cwd=ROOT,
                                 capture_output=True, text=True, timeout=30).stdout.split()
            for n in out:
                if n.endswith(".lean"):
                    aus.setdefault(n[:-5], set()).add(f"Branch {r}")
        wts = subprocess.run(["git", "worktree", "list", "--porcelain"], cwd=ROOT, capture_output=True, text=True,
                             timeout=30).stdout
        for w in re.findall(r"^worktree (.+)$", wts, re.M):
            for f in (Path(w) / "AustrianLawLean" / gesetz_dir).glob("*.lean"):
                aus.setdefault(f.stem, set()).add(f"Worktree {w}")
    except (OSError, subprocess.SubprocessError):
        pass
    return aus


def gruppieren(pars: list[dict], max_je_modul: int = 6) -> list[list[dict]]:
    """Folge der Paragraphen nach Überschriften (neue Überschrift, neues Modul), große Gruppen geteilt."""
    gruppen: list[list[dict]] = []
    for p in pars:
        if not gruppen or p["ueberschriften"] or len(gruppen[-1]) >= max_je_modul:
            if gruppen and len(gruppen[-1]) == 1 and not gruppen[-1][0]["ueberschriften"] and p["ueberschriften"]:
                pass
            gruppen.append([p])
        else:
            gruppen[-1].append(p)
    # sehr kleine Gruppen mit dem Vorgänger zusammenlegen, wenn er Platz hat
    aus: list[list[dict]] = []
    for g in gruppen:
        if aus and len(g) == 1 and len(aus[-1]) < 3:
            aus[-1] += g
        else:
            aus.append(g)
    return aus


def rs_block(e: dict) -> str:
    rs = ", ".join(e.get("rs", [])) or e.get("id", "")
    gz = "; ".join(e.get("geschaeftszahl", []))
    text = e.get("text", {})
    satz = text.get("Rechtssatz") or text.get("Text") or next(iter(text.values()), "")
    return f"**{rs}** (`{e.get('ecli', '')}`, {gz}; {e.get('datum', '')}): »{satz}«"


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("nr", type=int)
    ap.add_argument("--pakete", required=True)
    ap.add_argument("--aus", required=True)
    ap.add_argument("--gesetz", default="ABGB", help="Kurzname in stand.json und Verzeichnis unter AustrianLawLean/")
    ap.add_argument("--ohne-rechtsprechung", action="store_true")
    ap.add_argument("--anzahl", type=int, default=10)
    ap.add_argument("--offenes-recht", action="store_true", help="Gliederung mit offenesrecht.at abgleichen (Cache im Ausgabeverzeichnis)")
    a = ap.parse_args(argv)

    paket = next(p for p in json.loads(Path(a.pakete).read_text(encoding="utf-8")) if p.get("nr") == a.nr)
    aus = Path(a.aus) / str(a.nr)
    (aus / "module").mkdir(parents=True, exist_ok=True)
    gesnr = saetze.gesetzesnummer_zu(a.gesetz) or ""

    pars: list[dict] = []
    md = [f"# Paket {a.nr}: {paket['dokumente'][0][0]} bis {paket['dokumente'][-1][0]} ({len(paket['dokumente'])} Dokumente)\n"]
    fehlt = 0
    for bez, nor in paket["dokumente"]:
        eintrag = saetze.norm_zu_nor(nor) or {}
        art = "Art" if bez.startswith("Art") else "§"
        nummer = bez.split()[-1]
        try:
            st, quelle = saetze.paragraph_stellen(nor=nor, kurz=a.gesetz, nummer=nummer, art=art)
            roh = saetze.rohtext(nor, ueberschriften=False) or " ".join(s.text for s in st)
        except saetze.TextFehlt as e:
            st, quelle, roh = [], "", ""
            fehlt += 1
            md.append(f"## {bez} ({nor})\n\nTEXT FEHLT: {e}\n")
        ue = ueberschriften(gesnr, bez) if art == "§" else []
        erfasst = [d for d in eintrag.get("dateien", []) if d.endswith(".lean")]
        p = {"bezeichnung": bez, "nor": nor, "art": art, "nummer": nummer, "ueberschriften": ue,
             "erfasst_in": erfasst, "hash": bool(eintrag.get("hash")), "rohtext": roh,
             "stellen": [s.__dict__ for s in st], "quelle": Path(quelle).name if quelle else ""}
        if a.offenes_recht and st:
            units = saetze.offenes_recht_einheiten(gesnr, nummer, aus / "offenesrecht")
            p["offenes_recht"] = saetze.abgleich(st, units) if units is not None else ["nicht abgerufen"]
        pars.append(p)
        if st:
            md.append(f"## {bez} ({nor})" + (f" – {' / '.join(ue)}" if ue else "") + "\n")
            md.append(f"Stand: {'schon erfasst in ' + ', '.join(erfasst) if erfasst else 'nicht erfasst'}"
                      f"{' (mit Hash)' if p['hash'] else ''}; Quelle {p['quelle']}\n")
            md += [f"* `{s.schluessel}` ({s.bezeichnung}): {s.text}" for s in st]
            if p.get("offenes_recht"):
                md.append(f"\nAbgleich offenesrecht.at: {'; '.join(p['offenes_recht']) or 'Gliederung gleich'}")
            md.append("")
    (aus / "stellen.md").write_text("\n".join(md) + "\n", encoding="utf-8")
    (aus / "stellen.json").write_text(json.dumps(pars, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")

    # Rechtsprechung
    rs_je_par: dict[str, list[dict]] = {}
    treffer: dict[str, int | None] = {}
    if not a.ohne_rechtsprechung:
        import rechtsprechung  # noqa: E402
        rmd = [f"# Rechtsprechung Paket {a.nr} (RIS Justiz, erste {a.anzahl} Treffer je Paragraph)\n",
               "Nicht abgefragt: VwGH und VfGH. Jeder Rechtssatz ist zu lesen und einzuordnen (zu welcher Stelle, "
               "Lesart, Analogie oder nicht einschlägig); erst dann den Marker UNGELESEN im Modul entfernen.\n"]
        for p in pars:
            norm = f"{a.gesetz} {p['art']}{p['nummer']}"
            q = rechtsprechung.abfrage_lesen(norm, "Justiz", a.anzahl) or rechtsprechung.norm_abfragen(norm, "Justiz", a.anzahl)
            docs = [d for d in (rechtsprechung.dokument(i) for i in q["dokumente"]) if d]
            rs_je_par[p["bezeichnung"]] = docs
            treffer[p["bezeichnung"]] = q["treffer"]
            rmd.append(f"## {p['bezeichnung']}: {q['treffer']} Treffer, {len(docs)} gespeichert (abgerufen {q['abgerufen']})\n")
            rmd += [f"* {rs_block(d)}" for d in docs]
            rmd.append("")
        (aus / "rechtsprechung.md").write_text("\n".join(rmd) + "\n", encoding="utf-8")

    # Module
    vorhanden = vorhandene_module(a.gesetz)
    namen_md = [f"# Modulnamen Paket {a.nr}\n", "Vorschlag | Paragraphen | schon vorhanden",
                "---|---|---"]
    verwendet: set[str] = set()
    for g in gruppieren([p for p in pars if p["stellen"]]):
        ue = next((u for p in g for u in reversed(p["ueberschriften"]) if u), "")
        name = modulname(ue) if ue else f"Paragraph{_ascii(g[0]['nummer']).capitalize()}"
        ue = ue or g[0]["bezeichnung"]
        basis, i = name, 2
        while name in verwendet:
            name, i = f"{basis}{i}", i + 1
        verwendet.add(name)
        konflikt = sorted(vorhanden.get(name, set()))
        namen_md.append(f"`{name}` | {', '.join(p['bezeichnung'] for p in g)} | "
                        f"{'; '.join(konflikt) if konflikt else '–'}")
        bez = ", ".join(p["bezeichnung"].replace("§ ", "") for p in g)
        kopf = ["import AustrianLawLean.Grundlagen.Wertung", "", "/-!",
                f"# {ue} (§§ {bez} {a.gesetz})" if len(g) > 1 else f"# {ue} ({g[0]['bezeichnung']} {a.gesetz})", "",
                f"Fassung: RIS, geltende Fassung vom <Datum>, CC BY 4.0, (Gesetzesnummer `{gesnr}`): "
                + ", ".join(f"{p['bezeichnung']} (`{p['nor']}`)" for p in g) + ".", "", "Zitate:"]
        kopf += [f"* **{p['bezeichnung']} {a.gesetz}:** „{p['rohtext']}“" for p in g]
        kopf += ["", "Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.", "", "## Rechtsprechung", ""]
        if rs_je_par:
            kopf.append("Abgefragt am <Datum>, Justiz, mit Text, erste " + str(a.anzahl) + " Treffer: "
                        + ", ".join(f"{p['bezeichnung']} ({treffer.get(p['bezeichnung'])} Treffer)" for p in g)
                        + ". Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:")
            for p in g:
                for d in rs_je_par.get(p["bezeichnung"], []):
                    kopf.append(f"* UNGELESEN {p['bezeichnung']}, OGH {rs_block(d)}")
        else:
            kopf.append("(nicht vorbereitet)")
        kopf += ["", "## Spannungen", "", "## Befunde", "", "**Annahmen:**", "", "## Nicht modelliert", ""]
        for p in g:
            kopf += [f"* @nicht-modelliert {s['schluessel'].split('/', 1)[1]}: ZUORDNEN ({s['bezeichnung']}: "
                     f"„{s['text'][:60]}{'…' if len(s['text']) > 60 else ''}“)" for s in p["stellen"]]
        kopf += ["", "Keine Rechtsauskunft. Siehe README.", "-/", "",
                 f"namespace AustrianLawLean.{a.gesetz}.{name}", "", f"end AustrianLawLean.{a.gesetz}.{name}", ""]
        (aus / "module" / f"{name}.kopf.lean").write_text("\n".join(kopf), encoding="utf-8")
    (aus / "namen.md").write_text("\n".join(namen_md) + "\n", encoding="utf-8")
    print(f"Paket {a.nr}: {len(pars)} Dokumente, {sum(len(p['stellen']) for p in pars)} Stellen, {fehlt} ohne Text, "
          f"{len(verwendet)} Modulvorschläge, Rechtsprechung {'ja' if rs_je_par else 'nein'} -> {aus}")
    return 1 if fehlt else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
