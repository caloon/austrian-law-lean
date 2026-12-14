#!/usr/bin/env python3
"""Unabhängige Referenzrechnung für verify/golden/GeldAMPFG.lean (Vergleichsrechnung, Issue #914, Schritt 3: Geld, AMPFG).

Dieses Skript rechnet dieselbe Tabelle wie das Lean-Programm (Zeilenarten und Raster: Kopf von GeldAMPFG.lean), aber NUR aus dem
Wortlaut des Gesetzes, ganzzahlig mit `fractions.Fraction` (keine Gleitkommazahlen). Es ist nicht aus dem Lean-Code übersetzt und darf
ihn beim Schreiben und Ändern nicht nachbilden. Jede Regel nennt ihre Quelle.

Rechtsgrundlagen (Wortlaut im RIS, abgerufen am 14. 12. 2026 mit `python3 tools/ris.py AMPFG § <Nr>`; Arbeitsmarktpolitik-
Finanzierungsgesetz, BGBl. Nr. 315/1994):

* § 2 Abs 1 AMPFG (NOR40257466): "Der Arbeitslosenversicherungsbeitrag beträgt für Lehrlinge 2,3 vH und für die übrigen Versicherten
  5,9 vH der Beitragsgrundlage."
* § 2 Abs 3 Satz 1: "Der Arbeitslosenversicherungsbeitrag (Sonderbeitrag) ist vom Versicherten und vom Dienstgeber, soweit in den Abs. 4
  bis 6 nichts anderes bestimmt ist, zu gleichen Teilen zu tragen."
* § 2a Abs 1 (NOR40227682, bis 31. 12. 2026): "Abweichend von § 2 beträgt der vom Arbeitnehmer zu tragende Anteil des
  Arbeitslosenversicherungsbeitrages bei einer monatlichen Beitragsgrundlage 1. bis 1 648 € 0 vH, 2. über 1 648 bis 1 798 € 1 vH,
  3. über 1 798 bis 1 948 € 2 vH." Darüber (über der Z 3) gilt § 2 Abs 3: die Hälfte von 5,9 vH.
* § 2a Abs 3: "Der vom Dienstgeber zu tragende Anteil beträgt abweichend von § 2 Abs. 3 die Hälfte des gemäß § 2 Abs. 1 und 2 geltenden
  Arbeitslosenversicherungsbeitrages (Sonderbeitrages)."
* § 11 Abs 6 (NOR40280212): "§ 2a samt Überschrift tritt mit Ablauf des 31. Dezember 2026 außer Kraft. § 2a Abs. 1 bis 4 und 7 ist für
  zum 31. Dezember 2026 aufrechte Dienstverhältnisse weiterhin mit der Maßgabe anzuwenden, dass der gemäß § 2a Abs. 1 zum 31. Dezember
  2026 geltende Beitragssatz im jeweiligen Kalenderjahr wie folgt beträgt: 1. Beitragssatz gemäß Z 1 für zum 31. Dezember 2026 aufrechte
  Dienstverhältnisse 2027 0,5 vH 2028 1,0 vH 2029 1,5 vH 2030 2,0 vH 2031 2,5 vH; 2. Beitragssatz gemäß Z 2 ... 2027 1,5 vH 2028 2,0 vH
  2029 2,5 vH; 3. Beitragssatz gemäß Z 3 ... 2027 2,5 vH. § 2a Abs. 1 bis 4 und 7 ist für nach dem 31. Dezember 2026 beginnende
  Dienstverhältnisse weiterhin mit der Maßgabe anzuwenden, dass der Beitragssatz gemäß Z 1 im Jahr 2027 1,0 vH und im Jahr 2028 2,0 vH
  beträgt und der Beitragssatz gemäß Z 2 im Jahr 2027 2,0 vH beträgt."

Zwei Festlegungen stehen NICHT im Gesetzestext und sind hier wie im Lean-Modell Annahmen (also nicht unabhängig belegt):
(a) Für Jahre und Stufen, die § 11 Abs 6 nicht nennt, gilt der Satz nach § 2 Abs 3 (2,95 vH): Lesart (7) im Kopf des Lean-Moduls
    (der Wortlaut ließe auch zu, dass dort § 2a Abs 1 ohne Maßgabe weiter gilt: 0, 1, 2 vH).
(b) Der Beitrag wird auf ganze Cent abgerundet (das Gesetz regelt die Rundung des Beitrags nicht): Annahme (2) im Kopf des Lean-Moduls.
Beides ist hier als benannte Konstante bzw. Funktion sichtbar (NICHT_GENANNT, abrunden_auf_cent); der Vergleich prüft in diesen beiden
Punkten nur, dass Lean die genannte Annahme richtig umsetzt, nicht dass sie dem Gesetz entspricht.
Aufruf: `python3 verify/golden/geld_ampfg_ref.py > ref.tsv`.
"""
import sys
from fractions import Fraction
from math import floor

# Sätze in Hundertstel Prozent (1 vH = 100), als Bruch
GESAMT = {"lehrling": Fraction(230), "uebrige": Fraction(590)}        # § 2 Abs 1: 2,3 vH und 5,9 vH
NICHT_GENANNT = Fraction(590, 2)                                      # Annahme (a): § 2 Abs 3, die Hälfte von 5,9 vH = 2,95 vH

# § 2a Abs 1 Z 1 bis 3 (bis 31. 12. 2026): Anteil des Arbeitnehmers
ABS1 = {"eins": Fraction(0), "zwei": Fraction(100), "drei": Fraction(200)}

# § 11 Abs 6: Beitragssatz für das Kalenderjahr, je Lage des Dienstverhältnisses und Stufe (Z 1, 2, 3); in Hundertstel Prozent
UEBERGANG = {
    ("bestehend", "eins"): {2027: 50, 2028: 100, 2029: 150, 2030: 200, 2031: 250},
    ("bestehend", "zwei"): {2027: 150, 2028: 200, 2029: 250},
    ("bestehend", "drei"): {2027: 250},
    ("neu", "eins"): {2027: 100, 2028: 200},
    ("neu", "zwei"): {2027: 200},
}


def stufe(g, beitragsgrundlage_cent):
    """§ 2a Abs 1: 1. bis g1; 2. über g1 bis g2; 3. über g2 bis g3 (Euro, monatliche Beitragsgrundlage); sonst keine Stufe."""
    euro = Fraction(beitragsgrundlage_cent, 100)
    g1, g2, g3 = g
    if euro <= g1:
        return "eins"
    if g1 < euro <= g2:
        return "zwei"
    if g2 < euro <= g3:
        return "drei"
    return "keine"


def anteil_dienstnehmer(lage, jahr, st):
    """Anteil des Dienstnehmers in Hundertstel Prozent im Kalenderjahr (§ 2a Abs 1 bis 31. 12. 2026, § 11 Abs 6 danach)."""
    if st == "keine":
        return NICHT_GENANNT                       # über der dritten Grenze gilt § 2 Abs 3
    if jahr <= 2026:
        return ABS1[st]
    return Fraction(UEBERGANG.get((lage, st), {}).get(jahr, NICHT_GENANNT))


def abrunden_auf_cent(x):
    return floor(x)


def beitrag(beitragsgrundlage_cent, satz_hundertstel_prozent):
    """Beitrag in Cent: Beitragsgrundlage mal Satz (Hundertstel Prozent, also durch 10 000), auf Cent abgerundet (Annahme (b))."""
    return abrunden_auf_cent(Fraction(beitragsgrundlage_cent) * Fraction(satz_hundertstel_prozent) / 10000)


# --- Raster (muss mit GeldAMPFG.lean übereinstimmen; dort `grenzenRaster`, `bglRaster`) ----------------------------------------

GRENZEN = [(1648, 1798, 1948), (1700, 1850, 2000), (1, 2, 3), (5, 5, 10), (0, 0, 0), (7, 9, 9)]


def bgl_raster(g):
    folge = []
    for e in g:
        for d in (-100, -2, -1, 0, 1, 2, 100, 1000):
            folge.append(max(0, 100 * e + d))
    folge += [0, 1, 99, 100, 299999, 300000, 693000, 1000000, 10000000]
    gesehen = set()
    ergebnis = []
    for x in folge:
        if x not in gesehen:
            gesehen.add(x)
            ergebnis.append(x)
    return ergebnis


def main():
    zeilen = []
    for art in ("lehrling", "uebrige"):
        zeilen.append(f"AS\t{art}\tgesamt\t{int(GESAMT[art])}\n")
    for art in ("lehrling", "uebrige"):
        zeilen.append(f"AS\t{art}\thaelfte\t{int(GESAMT[art] / 2)}\n")      # § 2 Abs 3: zu gleichen Teilen
    zeilen.append(f"AS\tdienstgeber\tuebrige\t{int(GESAMT['uebrige'] / 2)}\n")  # § 2a Abs 3: die Hälfte
    for bp in (0, 1, 50, 100, 115, 150, 200, 230, 250, 295, 590, 10000):
        for b in list(range(301)) + [999, 1000, 1001, 9999, 10000, 10001, 123456, 299999, 300000, 693000, 1000000, 99999999]:
            zeilen.append(f"AB\t{b}\t{bp}\t{beitrag(b, bp)}\n")
    for g in GRENZEN:
        for b in bgl_raster(g):
            zeilen.append(f"AT\t{g[0]}\t{g[1]}\t{g[2]}\t{b}\t{stufe(g, b)}\n")
    for lage in ("bestehend", "neu"):
        for jahr in range(2026, 2037):
            for st in ("eins", "zwei", "drei", "keine"):
                zeilen.append(f"AA\t{lage}\t{jahr}\t{st}\t{int(anteil_dienstnehmer(lage, jahr, st))}\n")
    for g in GRENZEN:
        for lage in ("bestehend", "neu"):
            for jahr in range(2026, 2037):
                for b in bgl_raster(g):
                    bt = beitrag(b, anteil_dienstnehmer(lage, jahr, stufe(g, b)))
                    zeilen.append(f"AD\t{g[0]}\t{g[1]}\t{g[2]}\t{lage}\t{jahr}\t{b}\t{bt}\n")
                    zeilen.append(f"AR\t{g[0]}\t{g[1]}\t{g[2]}\t{lage}\t{jahr}\t{b}\t{max(0, b - bt)}\n")
    sys.stdout.write("".join(zeilen))


if __name__ == "__main__":
    main()
