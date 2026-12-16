#!/usr/bin/env python3
"""Freiwillige Aufgaben auf GitHub anzeigen (nur Lesezugriff, siehe protocol.txt).

Keine Rechtsauskunft. Siehe README.
"""

from __future__ import annotations

import argparse
import json
import re
import subprocess
from datetime import datetime, timedelta, timezone

REPO = "haraldschilly/austrian-law-lean"
LABEL = "agent-ready"
ARTEN = ("Recherche", "Gegenprobe", "Lean", "Review")
GROESSEN = ("S", "M", "L")
DAUER = timedelta(hours=72)
OHNE_ANSAGE = "keine strukturierte Ansage"


def seiten(pfad: str) -> list[dict]:
    """Erst nach erfolgreichem Abruf aller Seiten auswerten."""
    daten = subprocess.check_output(
        ["gh", "api", "--hostname", "github.com", "--method", "GET", "--paginate", "--slurp",
         f"repos/{REPO}/{pfad}"]
    )
    return [eintrag for seite in json.loads(daten) for eintrag in seite]


def auftrag(issue: dict) -> tuple[str, str] | None:
    if ("pull_request" in issue or issue["state"] != "open" or issue["locked"]
            or issue["assignees"] or LABEL not in {label["name"] for label in issue["labels"]}):
        return None
    kopf = (issue["body"] or "").lstrip().split("\n", 1)[0].split()
    if len(kopf) != 3 or kopf[0] != "Aufgabe:" or kopf[1] not in ARTEN or kopf[2] not in GROESSEN:
        return None
    return kopf[1], kopf[2]


def ansage(kommentare: list[dict], jetzt: datetime) -> dict:
    """Nur die erste Übernahme im freien Zustand zählt. Keine Warteliste."""
    inhaber = None
    ende = None
    for k in sorted(kommentare, key=lambda k: (k["created_at"], k["id"])):
        zeit = datetime.fromisoformat(k["created_at"].replace("Z", "+00:00"))
        if ende is not None and zeit >= ende:
            inhaber = None
        aktion = (k["body"] or "").split("\n", 1)[0].strip()
        autor = k["user"]
        if not autor:
            continue
        if aktion == "/claim" and not inhaber:
            inhaber = autor
            ende = zeit + DAUER
        elif inhaber and autor["id"] == inhaber["id"]:
            if aktion == "/release":
                inhaber = None
            elif aktion == "/submit":
                return {"status": "eingereicht", "konto": autor["login"]}
    if inhaber and ende is not None and jetzt < ende:
        return {"status": "reserviert", "konto": inhaber["login"], "bis": ende.isoformat()}
    return {"status": "frei"}


def beschreibung(stand: dict) -> str:
    if stand["status"] == "eingereicht":
        return f"eingereicht von @{stand['konto']}"
    if stand["status"] == "reserviert":
        return f"@{stand['konto']} bis {stand['bis']}"
    return OHNE_ANSAGE


def verweise(prs: list[dict]) -> dict[int, list[str]]:
    """Offene PRs mit Issue-Verweisen zur Prüfung vorlegen. Aktivität steht im PR."""
    treffer: dict[int, list[str]] = {}
    for pr in prs:
        text = f'{pr["title"]}\n{pr["body"] or ""}'
        for nr in set(re.findall(r"(?<![\w/])#([1-9][0-9]*)\b", text)):
            art = "Draft" if pr["draft"] else "PR"
            treffer.setdefault(int(nr), []).append(f'{art} #{pr["number"]}')
    return treffer


def liste(*, nummer=None, art=None, groesse=None) -> list[dict]:
    """Gemeinsamer Stand für CLI und Webseite. Nur öffentliche Metadaten weitergeben."""
    issues = seiten(f"issues?state=open&labels={LABEL}&sort=created&direction=asc&per_page=100")
    prs = verweise(seiten("pulls?state=open&per_page=100")) if issues else {}
    ergebnis = []
    for issue in issues:
        nr = issue["number"]
        if nummer is not None and nr != nummer:
            continue
        daten = auftrag(issue)
        if daten is None:
            continue
        typ, umfang = daten
        if (art and art != typ) or (groesse and groesse != umfang):
            continue
        kommentare = seiten(f"issues/{nr}/comments?per_page=100")
        stand = ansage(kommentare, datetime.now(timezone.utc))
        if nr in prs and stand["status"] == "frei":
            stand["status"] = "pr"
        ergebnis.append(dict(nr=nr, titel=issue["title"], art=typ, groesse=umfang, prs=prs.get(nr, []), **stand))
    return ergebnis


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--art", choices=ARTEN)
    parser.add_argument("--groesse", choices=GROESSEN)
    parser.add_argument("--frei", action="store_true", help="ohne aktive /claim-Ansage, /submit oder offenen PR-Verweis")
    parser.add_argument("--issue", type=int, help="eine Übernahme anhand der Issue-Nummer prüfen")
    args = parser.parse_args()
    try:
        zeilen = []
        for eintrag in liste(nummer=args.issue, art=args.art, groesse=args.groesse):
            if args.frei and eintrag["status"] != "frei":
                continue
            stand = beschreibung(eintrag)
            if eintrag["prs"]:
                stand += " · prüfen: " + ", ".join(eintrag["prs"])
            zeilen.append(f"https://github.com/{REPO}/issues/{eintrag['nr']}  "
                          f"{eintrag['art']} {eintrag['groesse']}  {stand}")
    except (OSError, subprocess.CalledProcessError, ValueError, KeyError, TypeError) as fehler:
        parser.exit(1, f"Aufgabenstatus unbekannt. GitHub-Abfrage fehlgeschlagen ({fehler}).\n")
    print("\n".join(zeilen) or "Keine passenden freigegebenen Aufgaben.")
    if zeilen:
        print("Auch formlose Ansagen, Überschneidungen und Fortschritt der Drafts nach CONTRIBUTING.md prüfen.")


if __name__ == "__main__":
    main()
