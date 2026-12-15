#!/usr/bin/env python3
"""Wohin die Werkzeuge RIS-Texte zwischenspeichern (`.ris-cache/`, nicht im Repo).

In einem `git worktree` schreiben alle Werkzeuge in den Zwischenspeicher des Haupt-Checkouts, nicht in den des
Worktrees. Sonst gingen beim Entfernen eines Worktrees die dort geholten Texte verloren, und spätere Läufe (etwa die
Offline-Zitatprüfung) fänden sie nicht mehr. Gelesen wird aus allen Zwischenspeichern (`leseverzeichnisse()`): dem
eigenen, dem Schreibziel, dem des Haupt-Checkouts und denen aus `RIS_CACHE_DIRS` (durch `:` getrennt). Mit der Umgebungsvariablen `RIS_CACHE_SCHREIBEN` lässt sich das Ziel
ausdrücklich setzen. Ohne git (etwa in der Kopie der Negativkontrollen) bleibt es beim eigenen `.ris-cache/`.

Nur Standardbibliothek.
"""

from __future__ import annotations

import os
import subprocess
from functools import lru_cache
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


@lru_cache(maxsize=None)
def haupt_checkout(wurzel: Path = ROOT) -> Path | None:
    """Wurzel des Haupt-Checkouts, wenn `wurzel` ein git worktree ist; sonst None."""
    try:
        common = subprocess.run(["git", "rev-parse", "--path-format=absolute", "--git-common-dir"], cwd=wurzel,
                                capture_output=True, text=True, timeout=10).stdout.strip()
    except (OSError, subprocess.SubprocessError):
        return None
    if not common or Path(common).name != ".git":  # Bare-Repo oder Submodul: kein Haupt-Checkout daneben
        return None
    haupt = Path(common).parent
    if haupt.resolve() == wurzel.resolve() or not haupt.is_dir():
        return None
    return haupt


def schreibziel(wurzel: Path = ROOT) -> Path:
    """Das Verzeichnis `.ris-cache`, in das geschrieben wird (siehe Modulkopf). Wird nicht angelegt."""
    ausdruecklich = os.environ.get("RIS_CACHE_SCHREIBEN", "")
    if ausdruecklich:
        return Path(ausdruecklich).expanduser().resolve()
    haupt = haupt_checkout(wurzel)
    return (haupt if haupt is not None else wurzel) / ".ris-cache"


def leseverzeichnisse(wurzel: Path = ROOT) -> list[Path]:
    """Alle Zwischenspeicher in Suchreihenfolge, ohne Doppelte; auch solche, die (noch) nicht bestehen."""
    kandidaten = [wurzel / ".ris-cache", schreibziel(wurzel)]
    haupt = haupt_checkout(wurzel)
    if haupt is not None:
        kandidaten.append(haupt / ".ris-cache")
    kandidaten += [Path(d).expanduser() for d in os.environ.get("RIS_CACHE_DIRS", "").split(":") if d]
    aus: list[Path] = []
    for d in kandidaten:
        if d.resolve() not in {x.resolve() for x in aus}:
            aus.append(d)
    return aus


def finde(name: str, wurzel: Path = ROOT) -> Path | None:
    """Die erste Datei `name` (relativ zum Zwischenspeicher, z. B. `gesetze/NOR….json`) in `leseverzeichnisse()`."""
    for d in leseverzeichnisse(wurzel):
        if (d / name).is_file():
            return d / name
    return None


if __name__ == "__main__":
    print(schreibziel())
