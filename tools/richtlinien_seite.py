#!/usr/bin/env python3
"""Webseiten-Erzeugung und Bauprüfung für die Seite „Richtlinien“ (konzepte/bmf-richtlinien.md, Abschnitt 5e).

Liest ausschließlich `quellen/richtlinien/gruppen.json`, die zugehörigen Register `quellen/richtlinien/<gruppe>.json`
und die Gruppenseiten unter `site/richtlinien/`. Läuft offline und nur mit der Python-Standardbibliothek, damit
`site/build.py` und `verify/test_richtlinien.py` dieselben Funktionen ohne externe Abhängigkeiten nutzen können.

Neue Gruppe ohne Umbau: Eintrag in `quellen/richtlinien/gruppen.json`, Register `quellen/richtlinien/<id>.json`
und Textdatei passend zum Feld `seite` (z. B. `richtlinien/bmf.html` -> `site/richtlinien/bmf.md`) mit dem
Platzhalter `<!-- RICHTLINIEN <id> -->`.
"""

from __future__ import annotations

import html
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

PLATZHALTER_RE = re.compile(r"<!--\s*RICHTLINIEN\s+([^>]*?)-->")
GRUPPE_PFLICHTFELDER = ("id", "name", "herausgeber", "quelle", "seite", "lizenz", "namensnennung")
RZ_RE = re.compile(r"^(\d+)([a-zA-Z]*)$")


def slugify(text: str) -> str:
    """ASCII-Slug für URLs (wie in `site/build.py` und `tools/richtlinien.py`)."""
    t = text.strip().lower()
    for alt, neu in (("ä", "ae"), ("ö", "oe"), ("ü", "ue"), ("ß", "ss")):
        t = t.replace(alt, neu)
    return re.sub(r"[^a-z0-9]+", "-", t).strip("-")


def rz_sort_key(rz: str) -> tuple[int, str, str]:
    """Numerische Sortierung von Randzahlen (`14` < `149` < `2518b` < `6103e`)."""
    s = rz.strip()
    m = RZ_RE.match(s)
    if m:
        return (int(m.group(1)), m.group(2).lower(), s)
    return (10**9, s.lower(), s)


def hash_kurz(hash_wert: str, laenge: int = 12) -> str:
    """Kürzt einen `sha256:...`-Hash auf die ersten `laenge` Hexadezimalzeichen."""
    wert = hash_wert.strip()
    if ":" in wert:
        _, wert = wert.split(":", 1)
    return wert[:laenge]


def _ueberholt_text(ue: dict) -> str:
    """Kurztext zu `ueberholt` eines Registereintrags: Norm, Hinweis, Prüfdatum."""
    return f"{ue.get('norm', '')}: {ue.get('hinweis', '')} (geprüft am {ue.get('geprueft', '')})"


def status_text(eintrag: dict) -> str:
    """Ehrlicher Hash-Status einer Registerstelle (ohne Lauf von `pruefen` nie ein stilles „aktuell“)."""
    status = str(eintrag.get("status") or "").strip()
    geprueft = str(eintrag.get("geprueft") or "").strip()
    abgerufen = str(eintrag.get("abgerufen") or "").strip()
    if status == "gilt":
        if geprueft and geprueft != abgerufen:
            return f"unverändert bei Prüfung am {geprueft}"
        return "seit Abruf nicht erneut geprüft"
    if status == "fassung_neuer":
        return "neuere Fassung, Text unverändert"
    if status == "geaendert":
        return "geändert, Prüfung offen"
    if status == "entfallen":
        return "entfallen, Prüfung offen"
    if status == "unlesbar":
        return "Abruf fehlgeschlagen"
    return f"unbekannt ({status})"


def gruppe_stem(gruppe: dict) -> str:
    """Kurzer URL-Präfix einer Gruppe aus ihrem Feld `seite` (z. B. `richtlinien/bmf.html` -> `bmf`)."""
    seite = str(gruppe.get("seite") or "").strip()
    if seite:
        return Path(seite).stem
    return slugify(str(gruppe.get("id") or "gruppe"))


def richtlinie_rel_url(gruppe: dict, richtlinie: str) -> str:
    """Ausgabepfad der Unterseite einer Richtlinie (z. B. `richtlinien/bmf-estr-2000.html`)."""
    return f"richtlinien/{gruppe_stem(gruppe)}-{slugify(richtlinie)}.html"


def gruppe_quelldatei(gruppe: dict, root: Path = ROOT) -> Path:
    """Markdown-Quelldatei einer Gruppe passend zu `seite` (`richtlinien/bmf.html` -> `site/richtlinien/bmf.md`)."""
    seite = str(gruppe["seite"]).strip()
    return root / "site" / Path(seite).with_suffix(".md")


def _quelle_kurzname(gruppe: dict) -> str:
    quelle = str(gruppe.get("quelle") or "").lower()
    if "findok.bmf.gv.at" in quelle:
        return "Findok"
    return "Quelle"


def _fassung_kurz(eintrag: dict) -> str:
    fassung = eintrag.get("fassung") or {}
    nr = fassung.get("nr")
    gilt_ab = fassung.get("gilt_ab") or "?"
    if nr is not None:
        return f"Nr. {nr} (ab {gilt_ab})"
    return f"ab {gilt_ab}"


def _modul_kurzname(pfad: str) -> str:
    return pfad.removeprefix("AustrianLawLean/").removesuffix(".lean")


def lade_und_pruefe(root: Path = ROOT) -> tuple[list[dict], dict[str, list[dict]]]:
    """Liest `gruppen.json` und alle Gruppenregister und bricht bei Fehlern mit `ValueError` ab.

    Geprüft wird (Fehler, keine Warnung):
    - `gruppen.json` vorhanden, nicht leer, Pflichtfelder je Gruppe, eindeutige Gruppen-ID, gültiger Pfad `seite`;
    - je Gruppe existiert die Registerdatei `quellen/richtlinien/<id>.json` und die Textdatei unter `site/`;
    - jeder Registereintrag hat die Pflichtfelder (`id`, `gruppe`, `richtlinie`, `fassung.gilt_ab`, `abgerufen`,
      `hash`, `url`, `status`, `dateien`) und eindeutige `id`;
    - jede Datei in `dateien` existiert unter `root`.
    """
    quellen_dir = root / "quellen" / "richtlinien"
    gruppen_pfad = quellen_dir / "gruppen.json"
    if not gruppen_pfad.is_file():
        raise ValueError(f"Richtlinien-Gruppendatei fehlt: {gruppen_pfad}")
    try:
        gruppen = json.loads(gruppen_pfad.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        raise ValueError(f"quellen/richtlinien/gruppen.json nicht lesbar: {exc}") from exc
    if not isinstance(gruppen, list) or not gruppen:
        raise ValueError("quellen/richtlinien/gruppen.json muss eine nichtleere JSON-Liste sein.")

    fehler: list[str] = []
    gesehene_gruppen: set[str] = set()
    gesehene_ids: set[str] = set()
    register: dict[str, list[dict]] = {}

    for idx, g in enumerate(gruppen):
        wo = f"quellen/richtlinien/gruppen.json[{idx}]"
        if not isinstance(g, dict):
            fehler.append(f"{wo}: Eintrag ist kein JSON-Objekt.")
            continue
        fehlt = [f for f in GRUPPE_PFLICHTFELDER if not isinstance(g.get(f), str) or not g[f].strip()]
        if fehlt:
            fehler.append(f"{wo}: Pflichtfeld(er) fehlen: {', '.join(fehlt)}")
            continue
        gid = g["id"].strip()
        if gid in gesehene_gruppen:
            fehler.append(f"{wo}: doppelte Gruppen-ID {gid!r}.")
            continue
        gesehene_gruppen.add(gid)

        seite = g["seite"].strip()
        if not seite.endswith(".html") or ".." in Path(seite).parts or seite.startswith("/"):
            fehler.append(f"{wo} ({gid}): ungültiger Seitenpfad {seite!r}.")
            continue

        quelldatei = gruppe_quelldatei(g, root)
        if not quelldatei.is_file():
            fehler.append(f"{wo} ({gid}): Quelldatei {quelldatei.relative_to(root).as_posix()} fehlt.")

        reg_pfad = quellen_dir / f"{gid}.json"
        if not reg_pfad.is_file():
            fehler.append(f"{wo} ({gid}): Registerdatei {reg_pfad.relative_to(root).as_posix()} fehlt.")
            register[gid] = []
            continue
        try:
            eintraege = json.loads(reg_pfad.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError) as exc:
            fehler.append(f"quellen/richtlinien/{gid}.json nicht lesbar: {exc}")
            register[gid] = []
            continue
        if not isinstance(eintraege, list):
            fehler.append(f"quellen/richtlinien/{gid}.json muss eine JSON-Liste sein.")
            register[gid] = []
            continue

        for e_idx, e in enumerate(eintraege):
            eid = e.get("id") if isinstance(e, dict) else None
            ewo = f"quellen/richtlinien/{gid}.json[{e_idx}] ({eid or '?'})"
            if not isinstance(e, dict):
                fehler.append(f"{ewo}: Eintrag ist kein JSON-Objekt.")
                continue
            if not isinstance(eid, str) or not eid.strip():
                fehler.append(f"{ewo}: Pflichtfeld 'id' fehlt.")
            elif eid in gesehene_ids:
                fehler.append(f"{ewo}: doppelte Register-ID {eid!r}.")
            else:
                gesehene_ids.add(eid)

            if e.get("gruppe") != gid:
                fehler.append(f"{ewo}: Feld 'gruppe' ({e.get('gruppe')!r}) passt nicht zu {gid!r}.")
            for pflicht in ("richtlinie", "abgerufen", "hash", "url", "status"):
                if not isinstance(e.get(pflicht), str) or not e[pflicht].strip():
                    fehler.append(f"{ewo}: Pflichtfeld '{pflicht}' fehlt.")
            fassung = e.get("fassung")
            if not isinstance(fassung, dict) or not isinstance(fassung.get("gilt_ab"), str) or not fassung["gilt_ab"].strip():
                fehler.append(f"{ewo}: Pflichtfeld 'fassung.gilt_ab' fehlt.")
            if (e.get("art") or "richtlinie") == "richtlinie":
                stelle = e.get("stelle")
                if not isinstance(stelle, dict) or not isinstance(stelle.get("rz"), str) or not stelle["rz"].strip():
                    fehler.append(f"{ewo}: Pflichtfeld 'stelle.rz' fehlt.")
            dateien = e.get("dateien")
            if not isinstance(dateien, list) or not dateien:
                fehler.append(f"{ewo}: Pflichtfeld 'dateien' fehlt oder ist leer.")
            else:
                for df in dateien:
                    if not isinstance(df, str) or not df.strip():
                        fehler.append(f"{ewo}: leerer Eintrag in 'dateien'.")
                    elif not (root / df).is_file():
                        fehler.append(f"{ewo}: Datei aus 'dateien' existiert nicht: {df}")

        register[gid] = eintraege

    if fehler:
        raise ValueError("\n".join(fehler))
    return gruppen, register


def gruppen_tabelle_md(gruppen: list[dict], register: dict[str, list[dict]]) -> str:
    """Erzeugt die Gruppenkarten (HTML, große Kacheln) für `<!-- RICHTLINIEN_GRUPPEN -->`."""
    esc = html.escape
    karten: list[str] = []
    for g in gruppen:
        eintraege = register.get(g["id"], [])
        abrufe = [str(e["abgerufen"]) for e in eintraege if e.get("abgerufen")]
        juengster = max(abrufe) if abrufe else "—"
        richtlinien = sorted({str(e["richtlinie"]) for e in eintraege if e.get("richtlinie")})
        kurz = ", ".join(richtlinien)
        lizenz = esc(str(g["lizenz"]))
        karten.append(
            f'<a class="entry-card" href="{esc(str(g["seite"]))}">'
            f'<b>{esc(str(g["name"]))} →</b>'
            f'<span>{esc(str(g["herausgeber"]))}: {len(eintraege)} Stellen aus {len(richtlinien)} Richtlinien'
            f'{" (" + esc(kurz) + ")" if kurz else ""}.<br>'
            f'Jüngster Abruf {esc(juengster)}, Lizenz {lizenz}.</span></a>'
        )
    return '<div class="entry">' + "".join(karten) + "</div>\n"


def sortierte_eintraege(eintraege: list[dict]) -> list[dict]:
    """Sortiert Einträge stabil nach Richtlinienkürzel und Randzahl."""
    return sorted(
        eintraege,
        key=lambda e: (
            str(e.get("richtlinie") or "").lower(),
            rz_sort_key(str((e.get("stelle") or {}).get("rz") or "")),
            str(e.get("id") or ""),
        ),
    )


def gruppe_tabelle_html(
    gruppe: dict,
    eintraege: list[dict],
    *,
    mit_unterseiten: bool = True,
) -> str:
    """Erzeugt die HTML-Tabelle aller verwendeten Stellen einer Gruppe für `<!-- RICHTLINIEN <id> -->`."""
    if not eintraege:
        return "<p><em>Noch keine Stellen in dieser Gruppe eingetragen.</em></p>"
    esc = html.escape
    spalten = gruppe_tabelle_spalten(gruppe)
    reihen = ["<tr>" + "".join(f'<td data-label="{esc(s["titel"])}">{c}</td>' for s, c in zip(spalten, zellen)) + "</tr>"
              for zellen in gruppe_tabelle_zellen(gruppe, eintraege, mit_unterseiten=mit_unterseiten)]
    return (
        # sortier- und filterbar über `site/seite.js` (AGENTS.md 3c)
        '<table class="richtlinien sortierbar"><thead><tr>'
        + "".join((f'<th data-filter="{s["filter"]}">' if s["filter"] else "<th>") + esc(s["titel"]) + "</th>" for s in spalten)
        + "</tr></thead><tbody>"
        + "".join(reihen)
        + "</tbody></table>\n"
    )


def gruppe_tabelle_spalten(gruppe: dict) -> list[dict]:
    """Spalten der Stellentabelle: Titel und Filter (`site/seite.js`; die Spalte mit dem Link in die Quelle hat keinen)."""
    return [{"titel": "Richtlinie", "filter": "wahl"}, {"titel": "Rz", "filter": "text"}, {"titel": "Fassung", "filter": "wahl"},
            {"titel": _quelle_kurzname(gruppe), "filter": None}, {"titel": "Lean-Module", "filter": "text"}]


def gruppe_tabelle_zellen(gruppe: dict, eintraege: list[dict], *, mit_unterseiten: bool = True) -> list[list[str]]:
    """Die Zellen (HTML, Links wie in den Markdown-Quellen) je Stelle, für das HTML und für die Daten an Astro."""
    esc = html.escape
    quelle_name = _quelle_kurzname(gruppe)
    aus: list[list[str]] = []
    for e in sortierte_eintraege(eintraege):
        rl = str(e["richtlinie"])
        stelle = e.get("stelle") or {}
        rz = str(stelle.get("rz") or "—")
        kapitel = str(stelle.get("kapitel") or "").strip()
        if mit_unterseiten:
            rl_url = richtlinie_rel_url(gruppe, rl)
            rl_zelle = f'<a href="{esc(rl_url)}">{esc(rl)}</a>'
        else:
            rl_zelle = esc(rl)
        rz_attr = f' title="{esc(kapitel)}"' if kapitel else ""
        rz_zelle = f"<span{rz_attr}>{esc(rz)}</span>"
        ue = e.get("ueberholt")
        if ue:
            rz_zelle += f' <span class="ueberholt" title="{esc(_ueberholt_text(ue))}">(überholt)</span>'
        fassung_zelle = esc(_fassung_kurz(e))
        findok_zelle = f'<a href="{esc(str(e["url"]))}">{esc(quelle_name)}</a>'
        mod_links = [
            f'<a href="{esc(df)}">{esc(_modul_kurzname(df))}</a>'
            for df in (e.get("dateien") or [])
        ]
        module_zelle = "<br>".join(mod_links)
        aus.append([rl_zelle, rz_zelle, fassung_zelle, findok_zelle, module_zelle])
    return aus


def ersetze_richtlinien_platzhalter(
    text: str,
    gruppen_map: dict[str, dict],
    register: dict[str, list[dict]],
    *,
    quelle_name: str = "",
    mit_unterseiten: bool = True,
    einschuebe: list[dict] | None = None,
) -> str:
    """Ersetzt alle `<!-- RICHTLINIEN <gruppe> -->` im Text; unbekannte Gruppen sind ein Fehler (`ValueError`). Mit
    `einschuebe` steht statt der Tabelle eine Marke `<div data-einschub="N"></div>` im Text und die Tabelle als Daten in
    `einschuebe[N]` (für den Bau mit Astro, `site/build.py`)."""
    wo = f"{quelle_name}: " if quelle_name else ""

    def _ersetze(m: re.Match[str]) -> str:
        gid = m.group(1).strip()
        if not gid or gid not in gruppen_map:
            raise ValueError(
                f"{wo}Platzhalter `<!-- RICHTLINIEN {gid} -->` nennt eine Gruppe ohne Eintrag in "
                "quellen/richtlinien/gruppen.json."
            )
        g, eintraege = gruppen_map[gid], register.get(gid, [])
        if einschuebe is None or not eintraege:
            return gruppe_tabelle_html(g, eintraege, mit_unterseiten=mit_unterseiten)
        einschuebe.append({"tabelle": {"klasse": "richtlinien", "labels": True, "spalten": gruppe_tabelle_spalten(g),
                           "zeilen": [{"zellen": z} for z in gruppe_tabelle_zellen(g, eintraege, mit_unterseiten=mit_unterseiten)]}})
        return f'\n<div data-einschub="{len(einschuebe) - 1}"></div>\n'

    return PLATZHALTER_RE.sub(_ersetze, text)


def richtlinie_unterseite_md(gruppe: dict, richtlinie: str, eintraege: list[dict]) -> dict:
    """Erzeugt die Unterseite einer einzelnen Richtlinie (ohne Wortlaut-Volltext der Randzahlen)."""
    sortiert = sortierte_eintraege(eintraege)
    titel_lang = str(sortiert[0].get("titel") or "").strip() if sortiert else ""
    ueberschrift = f"{richtlinie} — {titel_lang}" if titel_lang and titel_lang != richtlinie else richtlinie
    quelle_name = _quelle_kurzname(gruppe)

    fassungen_gesehen: list[str] = []
    for e in sortiert:
        f = e.get("fassung") or {}
        teile = []
        if f.get("nr") is not None:
            teile.append(f"Nr. {f['nr']}")
        if f.get("gilt_ab"):
            teile.append(f"gültig ab {f['gilt_ab']}")
        if f.get("gz"):
            teile.append(f"GZ {f['gz']}")
        eintrag_text = ", ".join(teile)
        if eintrag_text and eintrag_text not in fassungen_gesehen:
            fassungen_gesehen.append(eintrag_text)

    zurueck = (
        f'<p class="quelle"><a href="{html.escape(gruppe["seite"])}">← {html.escape(gruppe["name"])}</a>'
        ' · <a href="richtlinien.html">Alle Richtlinien</a></p>\n\n'
    )
    lizenz = gruppe["lizenz"]
    lizenz_url = gruppe.get("lizenz_url")
    lizenz_md = f"[{lizenz}]({lizenz_url})" if lizenz_url else lizenz
    beleg = gruppe.get("lizenz_beleg")
    lizenz_zeile = f"{gruppe['namensnennung']}; Lizenz {lizenz_md}"
    if beleg:
        lizenz_zeile += f" ([Beleg auf data.gv.at]({beleg}))"

    anzahl_text = "1 Randzahl" if len(sortiert) == 1 else f"{len(sortiert)} Randzahlen"
    zeilen = [
        zurueck + f"# {ueberschrift}",
        "",
        "*Inoffiziell, keine Rechtsauskunft. Richtlinien sind Auslegungsbehelfe ohne Bindungswirkung für "
        "Gerichte (siehe [Rechtsstatus](richtlinien.html#rechtsstatus)).*",
        "",
        f"* **Gruppe:** [{gruppe['name']}]({gruppe['seite']}) ({gruppe['herausgeber']})",
        f"* **Verwendete Stellen:** {anzahl_text}",
        f"* **Fassung(en) im Register:** {'; '.join(fassungen_gesehen) if fassungen_gesehen else '—'} "
        "(Fassungsdatum der Richtlinie, kein Anwendungszeitraum für einzelne Sachverhalte)",
        f"* **Quelle und Lizenz:** {lizenz_zeile}",
        "",
        "## Verwendete Randzahlen",
        "",
        "Diese Übersicht nennt je Stelle Fundstelle, Kapitel (Kurztitel aus dem Register), Fassungsangabe, "
        "Abrufdatum und die verweisenden Lean-Module. Sie gibt bewusst "
        "**keinen Volltext** der Randzahlen wieder; der vollständige Wortlaut steht jeweils unter dem Link in "
        f"der {quelle_name}.",
        "",
    ]

    for e in sortiert:
        stelle = e.get("stelle") or {}
        rz = str(stelle.get("rz") or "—")
        kapitel = str(stelle.get("kapitel") or "").strip()
        f = e.get("fassung") or {}
        kap = e.get("kapitelfassung") or {}
        mod_md = ", ".join(f"[{_modul_kurzname(df)}]({df})" for df in (e.get("dateien") or []))
        f_details = _fassung_kurz(e)
        if f.get("gz"):
            f_details += f", GZ {f['gz']}"
        if kap.get("gilt_ab"):
            f_details += f"; Kapitelfassung ab {kap['gilt_ab']}"

        abschnitt_titel = f"Rz {rz} — {kapitel}" if kapitel else f"Rz {rz}"
        zeilen.extend([
            f"### {abschnitt_titel}",
            "",
            f"* **Fundstelle:** {richtlinie} Rz {rz} ([in der {quelle_name} öffnen]({e['url']}))",
            f"* **Fassung:** {f_details}",
            f"* **Abgerufen:** am {e['abgerufen']}",
            *( [f"* **Überholt ({'nur Wert' if e['ueberholt'].get('art') == 'wert' else 'Regel geändert'}):** "
                f"{_ueberholt_text(e['ueberholt'])}"] if e.get("ueberholt") else [] ),
            f"* **Lean-Module:** {mod_md}",
            "",
        ])

    zeilen.append(zurueck.strip())
    return {
        "rel_url": richtlinie_rel_url(gruppe, richtlinie),
        "md": "\n".join(zeilen) + "\n",
        "quelle_datei": "",
        "titel": ueberschrift,
    }


def baue_richtlinien_seiten(
    root: Path = ROOT,
    *,
    mit_unterseiten: bool = True,
) -> tuple[str, dict[str, dict], dict[str, list[dict]], list[dict]]:
    """Lädt und prüft das Richtlinienregister und baut die Markdown-Quellen aller Gruppen- und Richtlinienseiten.

    Liefert `(gruppen_tabelle_md, gruppen_map, register, unterseiten)`.
    """
    gruppen, register = lade_und_pruefe(root)
    gruppen_map = {g["id"]: g for g in gruppen}
    uebersicht_md = gruppen_tabelle_md(gruppen, register)
    unterseiten: list[dict] = []

    for g in gruppen:
        gid = g["id"]
        quelldatei = gruppe_quelldatei(g, root)
        rel_quelle = quelldatei.relative_to(root).as_posix()
        roh = quelldatei.read_text(encoding="utf-8")
        text = ersetze_richtlinien_platzhalter(
            roh,
            gruppen_map,
            register,
            quelle_name=rel_quelle,
            mit_unterseiten=mit_unterseiten,
        )
        einschuebe: list[dict] = []
        text_einschub = ersetze_richtlinien_platzhalter(roh, gruppen_map, register, quelle_name=rel_quelle,
                                                        mit_unterseiten=mit_unterseiten, einschuebe=einschuebe)
        if "<!-- RICHTLINIEN_GRUPPEN -->" in text:
            text = text.replace("<!-- RICHTLINIEN_GRUPPEN -->", uebersicht_md)
            text_einschub = text_einschub.replace("<!-- RICHTLINIEN_GRUPPEN -->", uebersicht_md)
        unterseiten.append({
            "rel_url": g["seite"],
            "md": text,
            "quelle_datei": "",
            "titel": g["name"],
            **({"md_einschub": text_einschub, "einschuebe": einschuebe} if einschuebe else {}),
        })

        if mit_unterseiten:
            nach_rl: dict[str, list[dict]] = {}
            for e in register.get(gid, []):
                nach_rl.setdefault(str(e["richtlinie"]), []).append(e)
            for rl in sorted(nach_rl, key=str.lower):
                unterseiten.append(richtlinie_unterseite_md(g, rl, nach_rl[rl]))

    return uebersicht_md, gruppen_map, register, unterseiten
