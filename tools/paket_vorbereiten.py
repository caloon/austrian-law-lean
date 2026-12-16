#!/usr/bin/env python3
"""Bereitet ein Formalisierungspaket vor: Text mit Stellenschlüsseln, Rechtsprechung, Kopf-Skelette, Namensprüfung.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/paket_vorbereiten.py <nr> --pakete PAKETE.json --aus VERZEICHNIS [--ohne-rechtsprechung]
        [--gesetz ABGB] [--offenes-recht] [--offline]

`PAKETE.json` ist eine Liste von Paketen `{"nr": 21, "dokumente": [["§ 421", "NOR…"], …]}`. Geschrieben wird nach
`VERZEICHNIS/` selbst (z. B. `--aus ~/scratch/pakete/28`; früher kam noch `<nr>/` dazu). Der Text jedes Dokuments kommt aus
dem Dokument seiner Dokumentnummer (fehlt es im Zwischenspeicher, wird es einmal vom RIS geholt, außer mit `--offline`),
sonst aus der Gesamtfassung, aber nur, wenn es die Bezeichnung dort genau einmal gibt. Gelingt beides nicht oder passt die
Bezeichnung im Dokumentkopf nicht zur Paketliste, steht beim Dokument `TEXT FEHLT` und der Lauf endet mit Exit 1; es
wird nie ein anderer Artikel gleicher Nummer genommen.

* `stellen.md`: je Paragraph Überschrift, Dokumentnummer, Stand in `stand.json` (schon erfasst in …) und der Text
  Stelle für Stelle mit Schlüssel (`tools/saetze.py`); `stellen.json` dasselbe maschinenlesbar.
* `rechtsprechung.md`: je Paragraph die Abfrage, die Trefferzahl im RIS (Justiz) und die ersten zehn Treffer mit
  Rechtssatznummer, ECLI, Geschäftszahl, Datum und Text (über `tools/rechtsprechung.py`, mindestens 1 s Pause je Abfrage;
  schon gespeicherte Abfragen werden nicht wiederholt). Übergangsbestimmungen aus Änderungsgesetzen („Art. 10“ beim ABGB,
  im Dokument „(Anm.: aus BGBl. …)“) werden nicht abgefragt: Das RIS führt ihre Rechtsprechung nicht unter „ABGB Art. 10“,
  eine Abfrage ergäbe 0 Treffer, und das hieße nicht „keine Rechtsprechung“. Dort steht „nicht abgefragt“ mit Grund.
* `module/<Name>.kopf.lean`: Vorschlag je Modul (Paragraphen nach den Überschriften des RIS gruppiert, Übergangsbestimmungen
  nach dem Änderungsgesetz, Name `Uebergang<Jahr>` bzw. `Uebergang<Jahr>Nr<Nr>`): Kopf mit Titel,
  Fassung, wörtlichen Zitaten aus dem Zwischenspeicher, Rechtsprechung mit Marker `UNGELESEN` je Rechtssatz und je Stelle
  eine Zeile `@nicht-modelliert <Schlüssel>: ZUORDNEN`. Beide Marker meldet `tools/hinweise.py` als Fehler, bis der
  Agent jeden Rechtssatz gelesen und eingeordnet und jede Stelle zugeordnet hat (`@key` an der Definition oder eine echte
  Begründung). Das Skelett ist eine Hilfe, kein Zwang: Gruppierung, Namen und Modell bestimmt der Agent.
* `namen.md`: geplante Modulnamen gegen vorhandene Module (Arbeitsverzeichnis, alle lokalen Branches, alle Worktrees).

Eine Übergabedatei gibt es nicht mehr: Die Zeile der Modultabelle steht im Modul (`-- Modultabelle: … | …`, im Skelett
mit `ZUORDNEN`, das `tools/module_erzeugen.py` ablehnt), `python3 tools/module_erzeugen.py` erzeugt danach
`AustrianLawLean.lean` und `site/module.md`, der Stand liegt je Gesetz in `stand/` (`tools/integrieren.py --eintraege`).

Ohne Netz läuft alles außer der Rechtsprechung (`--ohne-rechtsprechung`); der Gesetzestext kommt aus dem Zwischenspeicher
(`python3 tools/saetze.py <NOR> --holen` holt ein fehlendes Dokument).
"""

from __future__ import annotations

import argparse
import datetime as dt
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


ABSCHNITT = re.compile(r"\b(Abschnitt|Hauptstück|Hauptstueck|Teil|Unterabschnitt|Kapitel|Titel)\b")


def abschnitt(p: dict) -> str | None:
    """Überschrift einer höheren Ebene („Vierter Abschnitt Strafbemessung“), mit der der Paragraph beginnt."""
    return next((u for u in p["ueberschriften"] if ABSCHNITT.search(u)), None)


def gruppieren(pars: list[dict], max_je_modul: int = 6) -> list[list[dict]]:
    """Folge der Paragraphen in Module. Übergangsbestimmungen aus Änderungsgesetzen (Feld `bgbl`) bilden je
    Änderungsgesetz eine Gruppe. Sonst: Hat fast jeder Paragraph eine eigene Überschrift (StGB), trennen nur Überschriften
    höherer Ebene (Abschnitt, Hauptstück) und die Größe (`max_je_modul`); sind Überschriften seltener (ABGB: Überschrift
    über einer Gruppe von Paragraphen), beginnt jede Überschrift ein neues Modul. Der Agent gruppiert danach frei."""
    nach_bgbl: dict[str, list[dict]] = {}
    for p in pars:
        if p.get("bgbl"):
            nach_bgbl.setdefault(p["bgbl"], []).append(p)
    pars = [p for p in pars if not p.get("bgbl")]
    je_paragraph = bool(pars) and sum(1 for p in pars if p["ueberschriften"]) > 0.6 * len(pars)
    gruppen: list[list[dict]] = []
    for p in pars:
        grenze = abschnitt(p) is not None if je_paragraph else bool(p["ueberschriften"])
        if not gruppen or grenze or len(gruppen[-1]) >= max_je_modul:
            gruppen.append([p])
        else:
            gruppen[-1].append(p)
    if not je_paragraph:
        # sehr kleine Gruppen mit dem Vorgänger zusammenlegen, wenn er Platz hat
        aus: list[list[dict]] = []
        for g in gruppen:
            if aus and len(g) == 1 and len(aus[-1]) < 3:
                aus[-1] += g
            else:
                aus.append(g)
        gruppen = aus
    return gruppen + list(nach_bgbl.values())


def gruppen_ueberschrift(g: list[dict]) -> str:
    """Name gebende Überschrift: Titel des Abschnitts, mit dem die Gruppe beginnt, sonst die des ersten Paragraphen."""
    a = abschnitt(g[0])
    if a:
        rest = ABSCHNITT.split(a)[-1].strip()   # „Besonderer Teil Erster Abschnitt Strafbare …“ → „Strafbare …“
        if rest:
            return rest
    return next((u for u in g[0]["ueberschriften"] if not ABSCHNITT.search(u)), "") \
        or next((u for p in g for u in reversed(p["ueberschriften"]) if u), "")


def uebergang_name(bgbl: str, alle: list[str]) -> str:
    """„BGBl. Nr. 136/1983“ → Uebergang1983; gibt es im Paket mehrere Änderungsgesetze desselben Jahres: Uebergang1983Nr136."""
    m = re.search(r"Nr\.\s*(\d+)/(\d{4})", bgbl)
    if not m:
        return "Uebergang"
    gleich = {b for b in alle if re.search(r"/" + m.group(2) + r"$", b)}
    return f"Uebergang{m.group(2)}" + (f"Nr{m.group(1)}" if len(gleich) > 1 else "")


def rechtsprechung_norm(gesetz: str, p: dict) -> str | None:
    """Die Norm für die Abfrage der Rechtsprechung („ABGB §466b“, „B-VG Art7“), None für Übergangsbestimmungen aus
    Änderungsgesetzen (die das RIS nicht unter dem geänderten Gesetz führt)."""
    if p.get("bgbl"):
        return None
    m = re.fullmatch(r"art(\d+[a-oq-z]*)(?:p(.+))?", p.get("pid", "").split("@")[0])
    if m:
        return f"{gesetz} Art{m.group(1)}" + (f" §{m.group(2)}" if m.group(2) else "")
    return f"{gesetz} {p['art']}{p['nummer']}"


def nicht_abfragbar(gesetz: str, p: dict) -> str:
    return (f"Übergangsbestimmung aus {p['bgbl']}. Das RIS führt Rechtsprechung dazu nicht unter „{gesetz} "
            f"{p['bezeichnung']}“ (eine solche Abfrage ergibt 0 Treffer, das hieße nicht „keine Rechtsprechung“), sondern "
            f"allenfalls unter dem Änderungsgesetz; von Hand suchen, etwa `python3 tools/ris.py judikatur --suchworte "
            f"\"{p['bgbl']}\" --text`, oder als nicht abgefragt vermerken")


def zitat(text: str) -> str:
    """Text einer Stelle als Zitat, das `tools/zitate.py` wiederfindet: ohne Anmerkungen des RIS („(Anm.: …)“, an ihrer
    Stelle „…“) und ohne Anführungszeichen im Gesetzestext (sie beendeten das Zitat; dort ebenfalls „…“)."""
    t = re.sub(r"\s*\(Anm\.?:?\s(?:[^()]|\([^()]*\))*\)\s*", " … ", text)
    t = re.sub(r"\s*[„“”‚‘»«\"]\s*", " … ", t)
    t = re.sub(r"(\s*…\s*)+", " … ", t).strip(" …")
    return t


def anfang(text: str, n: int = 60) -> str:
    """Anfang einer Stelle für die ZUORDNEN-Zeile, an einer Wortgrenze gekürzt (sonst fände `tools/zitate.py` das
    Bruchstück „forensisch-…“ nicht)."""
    z = zitat(text) or "…"
    if len(z) <= n:
        return z
    k = z.rfind(" ", 0, n)
    return z[:k if k > 20 else n].rstrip(" ,;:-") + " …"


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
    ap.add_argument("--offline", action="store_true", help="fehlende Dokumente nicht vom RIS holen")
    a = ap.parse_args(argv)

    paket = next(p for p in json.loads(Path(a.pakete).read_text(encoding="utf-8")) if p.get("nr") == a.nr)
    aus = Path(a.aus)
    (aus / "module").mkdir(parents=True, exist_ok=True)
    gesnr = saetze.gesetzesnummer_zu(a.gesetz) or ""

    pars: list[dict] = []
    md = [f"# Paket {a.nr}: {paket['dokumente'][0][0]} bis {paket['dokumente'][-1][0]} ({len(paket['dokumente'])} Dokumente)\n"]
    fehlt = 0
    for bez, nor in paket["dokumente"]:
        if saetze.bez_pid(bez) == "p0":
            # „§ 0“ der Gesamtfassung: Titel samt Liste aller Novellen, kein Normtext; nicht hashbar (Ratsche)
            md.append(f"## {bez} ({nor})\n\nnicht angeboten: Titel und Fundstellen, kein Normtext (nicht hashbar)\n")
            print(f"übersprungen: {bez} ({nor}): Titel und Fundstellen", file=sys.stderr)
            continue
        eintrag = saetze.norm_zu_nor(nor, historisch=False) or {}
        art = "Art" if bez.startswith("Art") else "§"
        nummer = bez.split()[-1]
        pid = saetze.bez_pid(bez)
        bgbl = None
        try:
            st, quelle = saetze.paragraph_stellen(nor=nor, kurz=a.gesetz, pid=pid, holen_erlaubt=not a.offline)
            roh = saetze.rohtext(nor, ueberschriften=False) or " ".join(s.text for s in st)
            if quelle.endswith(f"{nor}.html"):
                html_ = Path(quelle).read_text(encoding="utf-8", errors="replace")
                bgbl = saetze.nor_bgbl(html_) if art == "Art" else None
        except saetze.TextFehlt as e:
            st, quelle, roh = [], "", ""
            fehlt += 1
            print(f"TEXT FEHLT: {bez} ({nor}): {e}", file=sys.stderr)
            md.append(f"## {bez} ({nor})\n\nTEXT FEHLT: {e}\n")
        ue = ueberschriften(gesnr, bez) if art == "§" else ([f"Übergangsbestimmungen aus {bgbl}"] if bgbl else [])
        erfasst = [d for d in eintrag.get("dateien", []) if d.endswith(".lean")]
        schluessel_pid = st[0].schluessel.split("/")[1] if st else pid
        p = {"bezeichnung": bez, "nor": nor, "art": art, "nummer": nummer, "pid": schluessel_pid, "bgbl": bgbl,
             "ueberschriften": ue, "erfasst_in": erfasst, "hash": bool(eintrag.get("hash")), "rohtext": roh,
             "stellen": [s.__dict__ for s in st], "quelle": Path(quelle).name if quelle else ""}
        if a.offenes_recht and st:
            or_pid = saetze.offenes_recht_pid(gesnr, schluessel_pid)
            units = saetze.offenes_recht_einheiten(gesnr, or_pid, aus / "offenesrecht") if or_pid else None
            p["offenes_recht"] = saetze.abgleich(st, units) if units is not None else ["nicht abgerufen"]
        pars.append(p)
        if st:
            md.append(f"## {bez} ({nor}, Schlüssel `{gesnr}/{schluessel_pid}`)" + (f" – {' / '.join(ue)}" if ue else "") + "\n")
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
    abgerufen: dict[str, str] = {}
    nicht_abgefragt: dict[str, str] = {}
    if not a.ohne_rechtsprechung:
        import rechtsprechung  # noqa: E402
        rmd = [f"# Rechtsprechung Paket {a.nr} (RIS Justiz, erste {a.anzahl} Treffer je Paragraph)\n",
               "Nicht abgefragt: VwGH und VfGH. Jeder Rechtssatz ist zu lesen und einzuordnen (zu welcher Stelle, "
               "Lesart, Analogie oder nicht einschlägig); erst dann den Marker UNGELESEN im Modul entfernen.\n"]
        for p in pars:
            norm = rechtsprechung_norm(a.gesetz, p)
            if norm is None:
                grund = nicht_abfragbar(a.gesetz, p)
                nicht_abgefragt[p["bezeichnung"]] = grund
                rmd.append(f"## {p['bezeichnung']} ({p['nor']}): nicht abgefragt\n\n{grund}\n")
                continue
            q = rechtsprechung.abfrage_lesen(norm, "Justiz", a.anzahl) or rechtsprechung.norm_abfragen(norm, "Justiz", a.anzahl)
            docs = [d for d in (rechtsprechung.dokument(i) for i in q["dokumente"]) if d]
            rs_je_par[p["bezeichnung"]] = docs
            treffer[p["bezeichnung"]] = q["treffer"]
            abgerufen[p["bezeichnung"]] = q.get("abgerufen") or dt.date.today().isoformat()
            rmd.append(f"## {p['bezeichnung']}: Abfrage „{norm}“, {q['treffer']} Treffer, {len(docs)} gespeichert "
                       f"(abgerufen {q['abgerufen']})\n")
            if not q["treffer"]:
                rmd.append(f"0 Treffer heißt nur: Unter der Norm „{norm}“ ist im RIS (Justiz) nichts verzeichnet. "
                           "Ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist damit nicht geprüft.\n")
            rmd += [f"* {rs_block(d)}" for d in docs]
            rmd.append("")
        (aus / "rechtsprechung.md").write_text("\n".join(rmd) + "\n", encoding="utf-8")

    # Module
    monate = ["Jänner", "Februar", "März", "April", "Mai", "Juni", "Juli", "August", "September", "Oktober", "November",
              "Dezember"]
    d = dt.date.today()
    gf_tage = sorted(m.group(1) for p in pars if (m := re.search(r"_(\d{4}-\d\d-\d\d)\.html$", p["quelle"])))
    if gf_tage:   # Text aus der Gesamtfassung: deren Datum (Dokumente der Dokumentnummer: Tag der Vorbereitung)
        d = dt.date.fromisoformat(gf_tage[-1])
    heute = f"{d.day}. {monate[d.month - 1]} {d.year}"
    tage = sorted(abgerufen.values())
    abgefragt_am = (lambda x: f"{x.day}. {monate[x.month - 1]} {x.year}")(dt.date.fromisoformat(tage[-1])) if tage else heute
    vorhanden = vorhandene_module(a.gesetz)
    namen_md = [f"# Modulnamen Paket {a.nr}\n", "Vorschlag | Paragraphen | schon vorhanden",
                "---|---|---"]
    verwendet: set[str] = set()
    alle_bgbl = sorted({p["bgbl"] for p in pars if p.get("bgbl")})
    for g in gruppieren([p for p in pars if p["stellen"]]):
        ue = gruppen_ueberschrift(g)
        if g[0].get("bgbl"):
            name = uebergang_name(g[0]["bgbl"], alle_bgbl)
        elif ue:
            name = modulname(ue)
        else:
            nr = saetze.pid_bezeichnung(g[0]["pid"]).split(" ", 1)[1].replace(" § ", "Par").replace(" ", "")
            name = ("Paragraph" if g[0]["art"] == "§" else "Artikel") + _ascii(nr)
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
                f"Fassung: RIS, geltende Fassung vom {heute}, CC BY 4.0, {a.gesetz} (Gesetzesnummer `{gesnr}`): "
                + ", ".join(f"{p['bezeichnung']} (`{p['nor']}`)" for p in g) + ".", "", "Zitate:"]
        for p in g:
            kopf.append(f"* **{p['bezeichnung']} {a.gesetz}{' (' + p['bgbl'] + ')' if p.get('bgbl') else ''}:**"
                        + ("" if p["stellen"] else f" „{zitat(p['rohtext'])}“"))
            kopf += [f"  * {s['bezeichnung']}: „{zitat(s['text'])}“" for s in p["stellen"] if len(zitat(s["text"])) > 3]
        kopf += ["", "Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.", "", "## Rechtsprechung", ""]
        abgefragt = [p for p in g if p["bezeichnung"] in treffer]
        if abgefragt:
            kopf.append(f"Abgefragt am {abgefragt_am}, Justiz, mit Text, erste " + str(a.anzahl) + " Treffer: "
                        + ", ".join(f"{p['bezeichnung']} ({treffer.get(p['bezeichnung'])} Treffer)" for p in abgefragt)
                        + ". Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:")
            for p in abgefragt:
                for d in rs_je_par.get(p["bezeichnung"], []):
                    kopf.append(f"* UNGELESEN {p['bezeichnung']}, OGH {rs_block(d)}")
        for p in g:
            if p["bezeichnung"] in nicht_abgefragt:
                kopf.append(f"* {p['bezeichnung']}: nicht abgefragt ({nicht_abgefragt[p['bezeichnung']]})")
        if not abgefragt and not any(p["bezeichnung"] in nicht_abgefragt for p in g):
            kopf.append("(nicht vorbereitet)")
        kopf += ["", "## Spannungen", "", "## Befunde", "", "**Annahmen:**", "", "## Nicht modelliert", ""]
        for p in g:
            kopf += [f"* @nicht-modelliert {s['schluessel'].split('/', 1)[1]}: ZUORDNEN ({s['bezeichnung']}: "
                     + f"„{anfang(s['text'])}“)" for s in p["stellen"]]
        kopf += ["", "Keine Rechtsauskunft. Siehe README.", "-/", "",
                 f"-- Modultabelle: ZUORDNEN (Bestimmungen, etwa „§§ 1–3 {a.gesetz}, OGH RS…“) | ZUORDNEN (Beispiele für "
                 "Sätze in Code-Schrift)", "",
                 f"namespace AustrianLawLean.{a.gesetz}.{name}", "", f"end AustrianLawLean.{a.gesetz}.{name}", ""]
        (aus / "module" / f"{name}.kopf.lean").write_text("\n".join(kopf), encoding="utf-8")
    (aus / "namen.md").write_text("\n".join(namen_md) + "\n", encoding="utf-8")
    print(f"Paket {a.nr}: {len(pars)} Dokumente, {sum(len(p['stellen']) for p in pars)} Stellen, {fehlt} ohne Text, "
          f"{len(verwendet)} Modulvorschläge, Rechtsprechung {'ja' if treffer else 'nein'}"
          + (f" ({len(nicht_abgefragt)} Übergangsbestimmungen nicht abgefragt)" if nicht_abgefragt else "") + f" -> {aus}")
    if fehlt:
        print(f"FEHLER: {fehlt} Dokument(e) ohne Text (siehe TEXT FEHLT in {aus / 'stellen.md'}); nichts geraten", file=sys.stderr)
    return 1 if fehlt else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
