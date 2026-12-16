#!/usr/bin/env python3
"""Git-Merge-Treiber für den Rechtsstand `stand/*.json`: Dreiwegemerge je Eintrag statt je Textzeile.

Der Stand liegt je Gesetz in einer Datei (`tools/stand_daten.py`); git ruft den Treiber für jede Datei einzeln auf, die
beide Seiten geändert haben (auch für eine Datei, die beide Seiten neu angelegt haben: dann mit leerer Basis). Jede Datei
hat dieselbe Form wie früher das eine `stand.json`: Kopffelder und die Listen `normen`, `judikatur`, `abdeckung`.

Einrichtung (einmal je Klon, gilt für alle Worktrees): `tools/git_einrichten.sh`. Danach ruft git bei jedem Merge,
Rebase oder Cherry-pick, der eine Datei in `stand/` auf beiden Seiten ändert, auf:

    python3 tools/merge_stand.py %O %A %B %P
        # %O Basis, %A eigene Fassung (wird mit dem Ergebnis überschrieben), %B andere Fassung, %P Pfad (für Meldungen)

Ohne Einrichtung nimmt git den Textmerge. Der hat schon einmal still Felder benachbarter Einträge vertauscht; darum
den Treiber einrichten, bevor Paket-Branches gemergt werden.

Wie gemergt wird:

* Einträge von `normen` werden über (land, gesetzesnummer, art, nummer) erkannt, wie in `verify/test_ris.py`. Gibt es
  diese Bezeichnung in einer der drei Fassungen mehrmals (Übergangsbestimmungen verschiedener Änderungsgesetze, etwa
  ABGB „Art. 10“), kommt die `dokumentnummer` zum Schlüssel dazu. `judikatur`: (norm, gericht). `abdeckung`:
  (land, gesetzesnummer).
* Je Schlüssel: nur auf einer Seite geändert → diese Änderung; neu auf einer Seite → neu; auf einer Seite gelöscht und
  auf der anderen unverändert → gelöscht. Hat eine Seite `art`/`nummer` einer Norm geändert (gleiche Dokumentnummer), gilt
  das als derselbe Eintrag, nicht als Löschung plus neuer Eintrag.
* Auf beiden Seiten geändert → feldweise. Ohne Rückfrage zusammengeführt werden nur:
  - Listen (`dateien`, `historisch`, `bekannt`, `gesichtet`, `offen`) als Mengen: Zugänge und Abgänge beider Seiten;
  - Objekte (`bestimmungen` in `abdeckung`) je Schlüssel nach denselben Regeln;
  - die Kopfdaten `stand` und `geprueft`: das spätere Datum;
  - `hash`, `hash_art`, `hash_stand` als Einheit: Sie kommen gemeinsam von der Seite, die sie geändert hat. Haben beide
    Seiten denselben `hash`, gilt die Seite mit dem späteren `hash_stand`.
* **Echter Konflikt**, alles andere: dasselbe Feld auf beiden Seiten verschieden (etwa `dokumentnummer`, `notiz`, zwei
  verschiedene `hash`) oder gelöscht gegen geändert. Dann Meldung mit Eintrag und allen drei Werten, Konfliktmarker an der
  Stelle in der Datei, Exit 1. Git zeigt die Datei als Konflikt; von Hand lösen (beide Werte gegen das RIS prüfen),
  dann `git add`.
* Reihenfolge der Einträge wie beim Textmerge, aber über die Schlüssel (`git merge-file --union`, ein Schlüssel je
  Zeile): Einfügungen und Umordnungen beider Seiten bleiben erhalten, an derselben Stelle erst „eigen“, dann „andere“.
  Felder in der Reihenfolge der eigenen Fassung; neue Felder der anderen Seite stehen hinter ihrem Vorgänger.
* Ausgabe wie die Werkzeuge schreiben (`json.dumps(…, indent=2, ensure_ascii=False)` und Zeilenende); ein Merge ohne
  Änderung ist bytegleich.
* Geht der Merge je Eintrag nicht (eine Fassung ist kein gültiges JSON, etwa mit Konfliktmarkern; ein Schlüssel ist in
  einer Fassung doppelt; ein unerwarteter Fehler), fällt der Treiber auf `git merge-file` zurück und endet **immer** mit
  Exit 1, auch wenn der Textmerge ohne Marker aufgeht: Git zeigt die Datei als Konflikt, und erst ein Mensch prüft das
  Ergebnis (`python3 verify/test_ris.py`) und ruft `git add` auf. Geht auch das nicht, bleibt die eigene Fassung unverändert.
* „eigen“ und „andere“: Beim Merge ist „eigen“ der ausgecheckte Branch. Bei `git rebase` und `git cherry-pick` ist
  „eigen“ der Zielzweig (worauf übertragen wird) und „andere“ der übertragene Commit, genau umgekehrt zum Gefühl beim
  Rebase eines Paket-Branches auf main.
* Für `tools/integrieren.py --nach-merge` hinterlässt der Treiber eine Spur im git-Verzeichnis (`merge_stand.json`:
  welche Fassungen er gemergt hat). Daran erkennt `--nach-merge`, dass die Dateien in `stand/` wirklich vom Treiber stammen.

Auch ohne git aufrufbar, etwa zum Nachmergen von Hand:
    python3 tools/merge_stand.py basis.json eigen.json andere.json   # Ergebnis in eigen.json
"""

from __future__ import annotations

import json
import subprocess
import sys
from pathlib import Path

DATUMSFELDER = {"stand", "geprueft"}
# Felder, die nur gemeinsam stimmen: der Hash, sein Verfahren und der Tag der Prüfung
GRUPPEN = (("hash", "hash_art", "hash_stand"),)
LISTEN = ("normen", "judikatur", "abdeckung")


class _Fehlt:
    """Wert ist auf dieser Seite nicht vorhanden (Feld oder Eintrag fehlt bzw. wurde gelöscht)."""

    def __repr__(self) -> str:
        return "(fehlt)"


FEHLT = _Fehlt()


class Konflikt:
    def __init__(self, nr: int, pfad: str, eigen, andere, basis):
        self.nr, self.pfad, self.eigen, self.andere, self.basis = nr, pfad, eigen, andere, basis

    @property
    def marke(self) -> str:
        return f"@@KONFLIKT-{self.nr}@@"


class SchluesselFehler(Exception):
    pass


def _norm_k(x: dict) -> tuple:
    return (x.get("land"), x.get("gesetzesnummer"), x.get("art"), x.get("nummer"))


GRUNDSCHLUESSEL = {
    "normen": _norm_k,
    "judikatur": lambda x: (x.get("norm"), x.get("gericht")),
    "abdeckung": lambda x: (x.get("land"), x.get("gesetzesnummer")),
}


def _text(x) -> str:
    return json.dumps(x, sort_keys=True, ensure_ascii=False)


def _ist_datum(x) -> bool:
    return isinstance(x, str) and len(x) == 10 and x[4] == "-" and x[7] == "-" and x.replace("-", "").isdigit()


class Merge:
    def __init__(self) -> None:
        self.konflikte: list[Konflikt] = []

    def konflikt(self, pfad: str, eigen, andere, basis) -> Konflikt:
        k = Konflikt(len(self.konflikte) + 1, pfad, eigen, andere, basis)
        self.konflikte.append(k)
        return k

    # -- Werte ----------------------------------------------------------------------------------------------------------
    def wert(self, b, o, t, pfad: str, feld: str = ""):
        if o == t:
            return o
        if o == b:
            return t
        if t == b:
            return o
        if isinstance(o, dict) and isinstance(t, dict) and (b is FEHLT or isinstance(b, dict)):
            return self.objekt(b if isinstance(b, dict) else {}, o, t, pfad)
        if isinstance(o, list) and isinstance(t, list) and (b is FEHLT or isinstance(b, list)):
            return self.menge(b if isinstance(b, list) else [], o, t)
        if feld in DATUMSFELDER and _ist_datum(o) and _ist_datum(t):
            return max(o, t)
        return self.konflikt(pfad, o, t, b)

    def gruppen(self, b: dict, o: dict, t: dict, pfad: str) -> dict:
        """Entscheidet Felder, die nur gemeinsam stimmen (`GRUPPEN`), als Einheit; FEHLT heißt: Feld weglassen."""
        fest: dict = {}
        for gruppe in GRUPPEN:
            if not any(g in d for d in (b, o, t) for g in gruppe):
                continue
            bg, og, tg = (tuple(d.get(g, FEHLT) for g in gruppe) for d in (b, o, t))
            if og == tg or tg == bg:
                wahl = og
            elif og == bg:
                wahl = tg
            elif og[0] == tg[0]:   # derselbe Hash, nur Verfahren oder Prüftag verschieden: die später geprüfte Seite
                wahl = max(og, tg, key=lambda g: g[-1] if isinstance(g[-1], str) else "")
            else:
                zusammen = "/".join(gruppe)
                wahl = tuple(ov if ov == tv else self.konflikt(f"{pfad}.{g} ({zusammen} nur gemeinsam)", ov, tv, bv)
                             for g, bv, ov, tv in zip(gruppe, bg, og, tg))
            fest.update(zip(gruppe, wahl))
        return fest

    def objekt(self, b: dict, o: dict, t: dict, pfad: str) -> dict:
        fest = self.gruppen(b, o, t, pfad)
        erg: list[tuple[str, object]] = []
        for k, ov in o.items():
            if k in fest:
                if fest[k] is not FEHLT:
                    erg.append((k, fest[k]))
                continue
            bv, tv = b.get(k, FEHLT), t.get(k, FEHLT)
            if tv is FEHLT and bv is not FEHLT:          # auf der anderen Seite entfernt
                if ov == bv:
                    continue
                erg.append((k, self.konflikt(f"{pfad}.{k}", ov, FEHLT, bv)))
                continue
            erg.append((k, ov if tv is FEHLT else self.wert(bv, ov, tv, f"{pfad}.{k}", k)))
        neu = [(k, tv) for k, tv in t.items() if k not in o]
        for k, tv in neu:
            bv = b.get(k, FEHLT)
            if k in fest:
                if fest[k] is FEHLT:
                    continue
                tv = fest[k]
            elif bv is not FEHLT:                          # auf der eigenen Seite entfernt
                if tv == bv:
                    continue
                tv = self.konflikt(f"{pfad}.{k}", FEHLT, tv, bv)
            _einfuegen(erg, list(t), k, (k, tv), lambda e: e[0], neu_eigen=lambda kk: kk not in b)
        return dict(erg)

    def menge(self, b: list, o: list, t: list) -> list:
        bs, ts, os_ = {_text(x) for x in b}, {_text(x) for x in t}, {_text(x) for x in o}
        weg = bs - ts
        erg = [x for x in o if _text(x) not in weg]
        tschl = [_text(x) for x in t]
        for x in t:
            s = _text(x)
            if s in bs or s in os_:
                continue
            _einfuegen(erg, tschl, s, x, _text, neu_eigen=lambda kk: kk not in bs)
            os_.add(s)
        if all(isinstance(x, str) for x in erg + t) and o == sorted(o) and t == sorted(t):
            erg.sort()   # beide Seiten sortiert (etwa `dateien` aus tools/integrieren.py): Ergebnis auch
        return erg

    # -- Listen mit Schlüssel ------------------------------------------------------------------------------------------
    def eintraege(self, feld: str, b: list, o: list, t: list) -> list:
        grund = GRUNDSCHLUESSEL[feld]
        mehrfach: set = set()
        if feld == "normen":
            for liste in (b, o, t):
                gesehen: set = set()
                for x in liste:
                    if not isinstance(x, dict):
                        raise SchluesselFehler(f"{feld}: Eintrag ist kein Objekt: {str(x)[:80]}")
                    k = grund(x)
                    if k in gesehen:
                        mehrfach.add(k)
                    gesehen.add(k)

        def schl(x: dict) -> tuple:
            k = grund(x)
            return k + (x.get("dokumentnummer"),) if k in mehrfach else k

        def index(liste: list, name: str) -> dict:
            d: dict = {}
            for x in liste:
                if not isinstance(x, dict):
                    raise SchluesselFehler(f"{feld}: Eintrag in der Fassung „{name}“ ist kein Objekt: {str(x)[:80]}")
                k = schl(x)
                if k in d:
                    raise SchluesselFehler(f"{feld}: Schlüssel {k} in der Fassung „{name}“ doppelt")
                d[k] = x
            return d

        B, O, T = index(b, "Basis"), index(o, "eigen"), index(t, "andere")
        if feld == "normen":
            O, T = _umbenannt(B, O, T), _umbenannt(B, T, O)

        def name(k: tuple, x: dict) -> str:
            if feld == "normen":
                land = f"{x.get('land')} " if x.get("land") else ""
                return f"normen[{land}{x.get('kurz') or x.get('gesetzesnummer')} {x.get('art')} {x.get('nummer')} " \
                       f"({x.get('dokumentnummer')})]"
            return f"{feld}[{' '.join(str(v) for v in k if v)}]"

        def zusammen(k):
            bv, ov, tv = B.get(k, FEHLT), O.get(k, FEHLT), T.get(k, FEHLT)
            if tv is FEHLT and bv is not FEHLT:          # auf der anderen Seite gelöscht
                return None if ov is FEHLT or ov == bv else self.konflikt(
                    name(k, ov) + " (eigen geändert, andere Seite gelöscht)", ov, FEHLT, bv)
            if ov is FEHLT and bv is not FEHLT:          # auf der eigenen Seite gelöscht
                return None if tv == bv else self.konflikt(
                    name(k, tv) + " (eigen gelöscht, andere Seite geändert)", FEHLT, tv, bv)
            if ov is FEHLT:
                return tv
            if tv is FEHLT:
                return ov
            return self.wert(bv, ov, tv, name(k, ov))

        werte = {}
        for k in list(O) + [k for k in T if k not in O]:
            w = zusammen(k)
            if w is not None:
                werte[k] = w
        doppelt, gesehen = set(), set()
        for w in werte.values():
            if isinstance(w, dict):
                k = grund(w) + ((w.get("dokumentnummer"),) if feld == "normen" else ())
                (doppelt if k in gesehen else gesehen).add(k)
        if doppelt:
            raise SchluesselFehler(f"{feld}: das Ergebnis hätte doppelte Einträge {sorted(map(str, doppelt))[:3]}")
        return [werte[k] for k in _reihenfolge(list(B), list(O), list(T), werte)]

    def datei(self, b: dict, o: dict, t: dict) -> dict:
        b2, o2, t2 = dict(b), dict(o), dict(t)
        listen = {}
        for f in LISTEN:
            if isinstance(o.get(f), list) and isinstance(t.get(f), list):
                listen[f] = self.eintraege(f, b.get(f, []) if isinstance(b.get(f), list) else [], o[f], t[f])
                for d in (b2, o2, t2):
                    d.pop(f, None)
        kopf = self.objekt(b2, o2, t2, "")
        # Listen an ihre Stelle in der eigenen Fassung zurück
        erg = {}
        for k in o:
            if k in listen:
                erg[k] = listen[k]
            elif k in kopf:
                erg[k] = kopf[k]
        for k, v in kopf.items():
            erg.setdefault(k, v)
        return erg


def _umbenannt(B: dict, X: dict, Y: dict) -> dict:
    """Hat Seite X eine Norm umbenannt (Eintrag der Basis fehlt, ein neuer mit derselben Dokumentnummer ist da, den die
    andere Seite Y nicht hat), wird der neue Eintrag unter dem alten Schlüssel geführt: dann ist es eine Änderung von
    `art`/`nummer`, die sich mit Änderungen der anderen Seite (etwa `dateien`) mergen lässt, statt „gelöscht gegen
    geändert“ plus einem zweiten Eintrag."""
    neu: dict = {}
    for k, x in X.items():
        if k not in B and k not in Y:
            neu.setdefault(x.get("dokumentnummer"), []).append(k)
    umbenennen = {}
    for k, x in B.items():
        kand = neu.get(x.get("dokumentnummer"), [])
        if k not in X and len(kand) == 1 and kand[0] not in umbenennen:
            umbenennen[kand[0]] = k
    if not umbenennen:
        return X
    return {umbenennen.get(k, k): v for k, v in X.items()}


def _einfuegen(erg: list, andere_reihe: list, k, eintrag, schl, neu_eigen) -> None:
    """`eintrag` (Schlüssel `k`, aus der anderen Fassung) hinter seinen nächsten Vorgänger aus der anderen Fassung setzen,
    der schon im Ergebnis steht, und hinter die neuen eigenen Einträge, die direkt darauf folgen. Steht dort nach ihm
    nichts mehr, was auch im Ergebnis steht (angehängt), kommt er ans Ende."""
    pos = {schl(e): i for i, e in enumerate(erg)}
    andere = set(andere_reihe)
    j = andere_reihe.index(k)
    if not any(x in pos for x in andere_reihe[j + 1:]):
        erg.append(eintrag)
        return
    i = j - 1
    while i >= 0 and andere_reihe[i] not in pos:
        i -= 1
    stelle = pos[andere_reihe[i]] + 1 if i >= 0 else 0
    while stelle < len(erg) and neu_eigen(schl(erg[stelle])) and schl(erg[stelle]) not in andere:
        stelle += 1
    erg.insert(stelle, eintrag)


def _reihenfolge(b: list, o: list, t: list, werte: dict) -> list:
    """Reihenfolge der Einträge wie beim Textmerge, aber über die Schlüssel (ein Schlüssel je Zeile, `git merge-file
    --union`): Umordnungen und Einfügungen beider Seiten bleiben erhalten; fügen beide an derselben Stelle ein, kommen erst
    die eigenen, dann die anderen. Schlüssel, die dabei verloren gehen (Konflikt gelöscht gegen geändert), stehen hinter
    ihrem Vorgänger in ihrer Fassung."""
    import tempfile
    zeile = {k: json.dumps(list(k), ensure_ascii=False) for k in werte}
    zeile.update({k: json.dumps(list(k), ensure_ascii=False) for k in b if k not in zeile})
    zu_k = {z: k for k, z in zeile.items()}
    with tempfile.TemporaryDirectory(prefix="merge-stand-") as d:
        pfade = []
        for name, liste in (("eigen", o), ("basis", b), ("andere", t)):
            p = Path(d) / name
            p.write_text("".join(zeile[k] + "\n" for k in liste), encoding="utf-8")
            pfade.append(str(p))
        r = subprocess.run(["git", "merge-file", "-p", "--union", *pfade], capture_output=True, text=True, encoding="utf-8")
        if r.returncode < 0 or r.returncode > 127:
            raise ValueError(f"git merge-file für die Reihenfolge: {r.stderr.strip()}")
    folge, gesehen = [], set()
    for z in r.stdout.splitlines():
        k = zu_k.get(z)
        if k in werte and k not in gesehen:
            folge.append(k)
            gesehen.add(k)
    for quelle in (o, t):                                # verloren gegangene Schlüssel
        for i, k in enumerate(quelle):
            if k in werte and k not in gesehen:
                vor = next((x for x in reversed(quelle[:i]) if x in gesehen), None)
                folge.insert(folge.index(vor) + 1 if vor is not None else 0, k)
                gesehen.add(k)
    return folge


KOPFFELDER_DATEI = ("land", "gesetzesnummer", "indizes")   # wie in tools/stand_daten.py (Kopf einer Gesetzesdatei)


def kopf_zuerst(daten):
    """Kopffelder einer Gesetzesdatei vorn in fester Reihenfolge (wie `stand_daten.kopf_zuerst`): Ein Merge kann `indizes`
    sonst hinter `abdeckung` setzen, und `stand_daten.py pruefen` meldet das dann als „nicht im Format“."""
    if not (isinstance(daten, dict) and "gesetzesnummer" in daten):
        return daten
    kopf = {k: daten[k] for k in KOPFFELDER_DATEI if k in daten}
    return {**kopf, **{k: v for k, v in daten.items() if k not in kopf}}


def formatieren(daten) -> str:
    return json.dumps(kopf_zuerst(daten), indent=2, ensure_ascii=False) + "\n"


def _ersetzen(x, nach_marke: dict):
    if isinstance(x, Konflikt):
        nach_marke[x.marke] = x
        return x.marke
    if isinstance(x, dict):
        return {k: _ersetzen(v, nach_marke) for k, v in x.items()}
    if isinstance(x, list):
        return [_ersetzen(v, nach_marke) for v in x]
    return x


def mit_markern(daten) -> str:
    """Ausgabe mit Konfliktmarkern im Stil von git an den Stellen der Konflikte (absichtlich kein gültiges JSON)."""
    nach_marke: dict = {}
    text = formatieren(_ersetzen(daten, nach_marke))
    aus = []
    for zeile in text.splitlines():
        treffer = next((m for m in nach_marke if f'"{m}"' in zeile), None)
        if treffer is None:
            aus.append(zeile)
            continue
        k = nach_marke[treffer]
        einr = zeile[: len(zeile) - len(zeile.lstrip())]
        vor, _, nach = zeile.strip().partition(f'"{treffer}"')    # vor: '"feld": ' oder leer, nach: ',' oder leer

        def seite(w) -> list[str]:
            if w is FEHLT:
                return []
            z = json.dumps(w, indent=2, ensure_ascii=False).splitlines()
            z = [einr + vor + z[0]] + [einr + s for s in z[1:]]
            z[-1] += nach
            return z

        aus += [f"<<<<<<< eigen ({k.pfad})", *seite(k.eigen), "=======", *seite(k.andere), ">>>>>>> andere"]
    return "\n".join(aus) + "\n"


def mergen(basis: str, eigen: str, andere: str) -> tuple[str, list[Konflikt]]:
    """Dreiwegemerge der Texte dreier Fassungen einer Datei des Stands. Wirft json.JSONDecodeError (kein JSON), SchluesselFehler
    (Schlüssel doppelt, Eintrag kein Objekt) oder einen anderen Fehler, wenn es nicht je Eintrag geht."""
    m = Merge()
    erg = m.datei(json.loads(basis) if basis.strip() else {}, json.loads(eigen), json.loads(andere))
    if m.konflikte:
        return mit_markern(erg), m.konflikte
    return formatieren(erg), []


def _zeige(w) -> str:
    if w is FEHLT:
        return "(fehlt/gelöscht)"
    s = json.dumps(w, ensure_ascii=False)
    return s if len(s) <= 300 else s[:300] + " …"


def _blob(text: str) -> str:
    """git-Objektname eines Dateiinhalts (wie `git hash-object`)."""
    import hashlib
    daten = text.encode("utf-8")
    return hashlib.sha1(b"blob %d\0" % len(daten) + daten).hexdigest()


def _spur(texte: list[str], ergebnis: str, konflikte: int, name: str) -> None:
    """Spur für `tools/integrieren.py --nach-merge`: welche Fassungen der Treiber gemergt hat, je Pfad (im git-Verzeichnis
    des Worktrees, `merge_stand.json`). Ohne git still nichts."""
    try:
        r = subprocess.run(["git", "rev-parse", "--git-dir"], capture_output=True, text=True)
        if r.returncode != 0:
            return
        datei = Path(r.stdout.strip(), "merge_stand.json")
        try:
            spur = json.loads(datei.read_text(encoding="utf-8"))
        except (OSError, ValueError):
            spur = {}
        if not isinstance(spur, dict) or "pfad" in spur:   # ältere Form: eine Spur für eine Datei
            spur = {}
        spur[name] = {"basis": _blob(texte[0]), "eigen": _blob(texte[1]), "andere": _blob(texte[2]),
                      "ergebnis": _blob(ergebnis), "konflikte": konflikte}
        datei.write_text(json.dumps(spur, ensure_ascii=False, indent=1, sort_keys=True) + "\n", encoding="utf-8")
    except OSError:
        pass


def _rueckfall(name: str, grund: str, o_pfad: Path, a_pfad: Path, b_pfad: Path) -> int:
    """Textmerge mit `git merge-file` (Marker bei Konflikten in %A), immer Exit 1: das Ergebnis prüft ein Mensch."""
    print(f"merge_stand: {name}: kein Merge je Eintrag möglich ({grund}).", file=sys.stderr)
    try:
        r = subprocess.run(["git", "merge-file", "-L", "eigen", "-L", "basis", "-L", "andere",
                            str(a_pfad), str(o_pfad), str(b_pfad)], capture_output=True, text=True)
    except OSError as e:
        print(f"  Auch der Textmerge ging nicht ({e}); {name} ist die eigene Fassung, unverändert. Von Hand mergen.",
              file=sys.stderr)
        return 1
    if r.returncode == 0:
        print(f"  Textmerge mit git merge-file ging ohne Marker auf, ist aber ungeprüft (Felder benachbarter Einträge können "
              f"vertauscht sein). Darum trotzdem Konflikt: prüfen (python3 verify/test_ris.py, git diff), dann git add {name}.",
              file=sys.stderr)
    elif 0 < r.returncode < 128:
        print(f"  Textmerge mit git merge-file: {r.returncode} Konfliktstelle(n), Marker in {name}; von Hand lösen, "
              f"prüfen (python3 verify/test_ris.py), dann git add {name}.", file=sys.stderr)
    else:
        print(f"  git merge-file ist gescheitert ({r.stderr.strip()}); {name} unverändert (eigene Fassung). Von Hand mergen.",
              file=sys.stderr)
    return 1


def main(argv: list[str]) -> int:
    if len(argv) not in (3, 4) or argv[0] in ("-h", "--help"):
        print(__doc__)
        return 0 if argv[:1] in (["-h"], ["--help"]) else 2
    o_pfad, a_pfad, b_pfad = (Path(x) for x in argv[:3])
    name = argv[3] if len(argv) == 4 else str(a_pfad)
    try:
        texte = [p.read_text(encoding="utf-8") for p in (o_pfad, a_pfad, b_pfad)]
        ergebnis, konflikte = mergen(*texte)
    except json.JSONDecodeError as e:
        return _rueckfall(name, f"kein gültiges JSON: {e}", o_pfad, a_pfad, b_pfad)
    except SchluesselFehler as e:
        return _rueckfall(name, str(e), o_pfad, a_pfad, b_pfad)
    except Exception as e:  # noqa: BLE001  jeder andere Fehler: nie still, nie mit Traceback allein
        return _rueckfall(name, f"unerwarteter Fehler {type(e).__name__}: {e}", o_pfad, a_pfad, b_pfad)
    a_pfad.write_text(ergebnis, encoding="utf-8")
    _spur(texte, ergebnis, len(konflikte), name)
    if konflikte:
        print(f"merge_stand: {name}: {len(konflikte)} echte(r) Konflikt(e), Marker in der Datei; beide Werte prüfen "
              f"(RIS), von Hand lösen, dann git add {name}", file=sys.stderr)
        for k in konflikte:
            print(f"  KONFLIKT {k.nr}: {k.pfad}\n    Basis:  {_zeige(k.basis)}\n    eigen:  {_zeige(k.eigen)}\n"
                  f"    andere: {_zeige(k.andere)}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
