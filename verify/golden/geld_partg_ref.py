#!/usr/bin/env python3
"""Unabhängige Referenzrechnung für verify/golden/GeldPartG.lean (Vergleichsrechnung, Issue #914, Schritt 3: Geld, PartG).

Dieses Skript rechnet dieselbe Tabelle wie das Lean-Programm (Zeilenarten und Raster: Kopf von GeldPartG.lean), aber NUR aus dem
Wortlaut des Gesetzes, ganzzahlig mit `fractions.Fraction` (keine Gleitkommazahlen). Es ist nicht aus dem Lean-Code übersetzt und darf ihn
beim Schreiben und Ändern nicht nachbilden (insbesondere nicht die Ganzzahlformel `(v * p + 499999) / 500000 * 500`): Die Regel unten
steht so im Gesetz, jede Zeile nennt ihre Quelle.

Rechtsgrundlage (Wortlaut im RIS, abgerufen am 14. 12. 2026 mit `python3 tools/ris.py "PartG 2012" § 14`; Parteiengesetz 2012,
BGBl. I Nr. 56/2012, NOR40245754):

* § 14 Abs 2 PartG: "Die Beträge in § 2 Z 5, § 4, § 6 Abs. 1a, 2, 5 und 6 sowie § 7 Abs. 1 und 2 vermindern oder erhöhen sich jährlich
  in jenem Maß, in dem sich der von der Bundesanstalt Statistik Österreich verlautbarte Verbraucherpreisindex 2015 oder der an seine
  Stelle tretende Index des Vorjahres verändert, wobei die sich ergebenden Beträge auf den nächsthöheren € 5,- Betrag aufzurunden
  sind. Die sich daraus für das betreffende Kalenderjahr ergebenden Beträge sind von der Bundesanstalt Statistik Österreich unverzüglich
  zu verlautbaren."

Daraus folgt die Rechnung dieses Skripts (Betrag des Vorjahres B in Euro, Veränderung des Index v in Prozent, hier ausgedrückt als
Faktor f = p / 1000 mit p Promille; 8,5 % Erhöhung sind p = 1085):

    ergebender Betrag = B * f   (exakt, als Bruch)
    Ergebnis = der kleinste durch 5 Euro teilbare Betrag, der nicht unter dem ergebenden Betrag liegt   ("auf den nächsthöheren
               € 5,- Betrag aufzurunden"; ein Betrag, der schon durch 5 teilbar ist, ist sein eigener nächsthöherer Betrag: Lesart)

Die strikte Lesart (Zeilenart X: stets der nächste durch 5 Euro teilbare Betrag, der echt über dem ergebenden Betrag liegt) rechnet
dieselbe Tabelle mit "echt größer". Die Lesart "nicht unter" stützt die Verlautbarung (Statistik Austria, Datei vom 13. 2. 2026,
Valorisierte_Betraege_Parteiengesetz_2012_2026.pdf, abgerufen am 14. 12. 2026): Sponsoring 2024: 7.500 EUR * 1,078 = 8.085 EUR genau.

Beträge im Gesetzestext (Zeilenart W), Wortlaut RIS:
* § 4 Abs 1 Satz 1: "maximal 7 Millionen Euro"; Satz 3: "bis zu einem Betrag von 15 000 Euro".
* § 6 Abs 1a: "höchstens Spenden im Gesamtwert von € 750.000"; "um weitere € 200.000 je Landtagswahl".
* § 6 Abs 2: "Einzelspenden über € 150,-"; "den Betrag von € 500,- übersteigen ist zusätzlich die Postleitzahl".
* § 6 Abs 5: "Spenden ... nur in der Höhe von insgesamt € 7.500 zulässig".
* § 6 Abs 6 Z 6: "sofern die Spende im Einzelfall € 500,- übersteigt" (ausländische Spender); Z 7: Barspende "den Betrag von € 500,- übersteigt";
  Z 8: anonyme Spender "mehr als € 150,-"; Z 9: nicht genannter Dritter "mehr als € 150,-".
* § 7 Abs 1: "den Betrag von € 7.500,- übersteigt"; § 7 Abs 2: "pro Inserat den Betrag von € 2.500,- übersteigen".

Beträge der Verlautbarung (Zeilenart B): Tabelle "Valorisierung nach dem Parteiengesetz" von Statistik Austria (BGBl. Nr. 125/2022,
§ 14 Abs 1 und 2; Index 2022: 8,5 %, 2023: 7,8 %, 2024: 3,0 %, 2025: 3,5 %), hier Zeile für Zeile aus dem PDF abgeschrieben
(sha256 138963880d0d03df9e40efe7e0b44fad27d954984adf57ea9a0a1718db388d0f). Für 2022 führt die Tabelle nur fünf Zeilen (§ 4 Abs 1,
§ 6 Abs 1a, Abs 5); die übrigen Felder 2022 sind der Wortlaut (die Schwellen standen vor 2023 nicht im Gesetz, § 16 Abs 11 PartG:
BGBl. I Nr. 125/2022 in Kraft 1. 1. 2023). Die Verlautbarung gibt es für 2023 bis 2026; Zeilenart N (Jahr: ja/nein) ist daher "ja" für
2023 bis 2026 und sonst "nein"; für 2022 ist `betraege` bewusst leer (die Schwellen von 2022 sind nicht das geltende Recht).
Aufruf: `python3 verify/golden/geld_partg_ref.py > ref.tsv`.
"""
import sys
from fractions import Fraction
from math import ceil, floor

CENT_PRO_EURO = 100
FUENF_EURO = 5 * CENT_PRO_EURO


def euro_aufrunden_5(cent):
    """Der kleinste durch 5 Euro teilbare Betrag (in Cent), der nicht unter `cent` liegt (§ 14 Abs 2 Satz 1 PartG)."""
    betrag_euro = Fraction(cent, CENT_PRO_EURO)
    return ceil(betrag_euro / 5) * 5 * CENT_PRO_EURO


def euro_aufrunden_5_strikt(bruch_cent):
    """Der kleinste durch 5 Euro teilbare Betrag (in Cent), der echt über dem Betrag liegt (strikte Lesart von "nächsthöheren")."""
    betrag_euro = Fraction(bruch_cent) / CENT_PRO_EURO
    return (floor(betrag_euro / 5) + 1) * 5 * CENT_PRO_EURO


def fortschreiben(vorjahr_cent, promille):
    """Betrag des Vorjahres mal Veränderung des Index (Faktor promille/1000), auf den nächsthöheren 5-Euro-Betrag aufgerundet."""
    ergebender_betrag = Fraction(vorjahr_cent) * Fraction(promille, 1000)
    return euro_aufrunden_5(ergebender_betrag)


def fortschreiben_strikt(vorjahr_cent, promille):
    return euro_aufrunden_5_strikt(Fraction(vorjahr_cent) * Fraction(promille, 1000))


# --- Beträge: Gesetzestext (W) und Verlautbarung (B), in Cent --------------------------------------------------------------

def euro(e, cent=0):
    return e * 100 + cent


# Feldschlüssel in der Reihenfolge der Normen
FELDER = ["P4_1_wahlwerbung", "P4_1_freibetrag", "P6_1a_gesamt", "P6_1a_landtag", "P6_2_melde", "P6_2_plz", "P6_5_spender",
          "P6_6z6_ausland", "P6_6z7_bar", "P6_6z8_anonym", "P6_6z9_dritter", "P7_1_sponsoring", "P7_2_inserat"]

WORTLAUT = {
    "P4_1_wahlwerbung": euro(7_000_000),   # § 4 Abs 1: "maximal 7 Millionen Euro"
    "P4_1_freibetrag": euro(15_000),       # § 4 Abs 1: "15 000 Euro"
    "P6_1a_gesamt": euro(750_000),         # § 6 Abs 1a: "€ 750.000"
    "P6_1a_landtag": euro(200_000),        # § 6 Abs 1a: "weitere € 200.000 je Landtagswahl"
    "P6_2_melde": euro(150),               # § 6 Abs 2: "über € 150,-"
    "P6_2_plz": euro(500),                 # § 6 Abs 2: "€ 500,- übersteigen"
    "P6_5_spender": euro(7_500),           # § 6 Abs 5: "€ 7.500"
    "P6_6z6_ausland": euro(500),           # § 6 Abs 6 Z 6
    "P6_6z7_bar": euro(500),               # § 6 Abs 6 Z 7
    "P6_6z8_anonym": euro(150),            # § 6 Abs 6 Z 8
    "P6_6z9_dritter": euro(150),           # § 6 Abs 6 Z 9
    "P7_1_sponsoring": euro(7_500),        # § 7 Abs 1
    "P7_2_inserat": euro(2_500),           # § 7 Abs 2
}

# Verlautbarung Statistik Austria, Spalte "Betrag" je "ab 01.01.JJJJ" (EUR, Cent dort mit Komma); 2022 nur die fünf Zeilen der Tabelle.
VERLAUTBARUNG = {
    # Feld: {Jahr: Betrag in Cent}
    "P4_1_wahlwerbung": {2022: euro(7_406_195), 2023: euro(8_035_725), 2024: euro(8_662_515), 2025: euro(8_922_395), 2026: euro(9_234_680)},
    "P4_1_freibetrag": {2022: euro(15_870, 42), 2023: euro(17_220), 2024: euro(18_565), 2025: euro(19_125), 2026: euro(19_795)},
    "P6_1a_gesamt": {2022: euro(793_520, 91), 2023: euro(860_970), 2024: euro(928_130), 2025: euro(955_975), 2026: euro(989_435)},
    "P6_1a_landtag": {2022: euro(211_600), 2023: euro(229_590), 2024: euro(247_500), 2025: euro(254_925), 2026: euro(263_850)},
    "P6_2_melde": {2024: euro(165), 2025: euro(170), 2026: euro(180)},
    "P6_2_plz": {2024: euro(540), 2025: euro(560), 2026: euro(580)},
    "P6_5_spender": {2022: euro(7_935, 21), 2023: euro(8_610), 2024: euro(9_285), 2025: euro(9_565), 2026: euro(9_900)},
    "P6_6z6_ausland": {2024: euro(540), 2025: euro(560), 2026: euro(580)},
    "P6_6z7_bar": {2024: euro(540), 2025: euro(560), 2026: euro(580)},
    "P6_6z8_anonym": {2024: euro(165), 2025: euro(170), 2026: euro(180)},
    "P6_6z9_dritter": {2024: euro(165), 2025: euro(170), 2026: euro(180)},
    "P7_1_sponsoring": {2024: euro(8_085), 2025: euro(8_330), 2026: euro(8_625)},
    "P7_2_inserat": {2024: euro(2_695), 2025: euro(2_780), 2026: euro(2_880)},
}


def betrag(feld, jahr):
    """Betrag eines Feldes in einem Jahr: die Verlautbarung, wo die Tabelle für das Jahr eine Zeile führt; sonst der Wortlaut
    (die Tabelle führt die Schwellen bis 2023 nicht, weil sie dort noch nicht valorisiert sind; 2022: nicht geltendes Recht)."""
    return VERLAUTBARUNG[feld].get(jahr, WORTLAUT[feld])


# --- Raster (muss mit GeldPartG.lean übereinstimmen; dort `tabellenBetraege`, `rasterBetraege`, `promille`) -----------------------

TABELLENBETRAEGE = [
    700000000, 740619500, 803572500, 866251500, 892239500, 923468000,
    1500000, 1587042, 1722000, 1856500, 1912500, 1979500,
    75000000, 79352091, 86097000, 92813000, 95597500, 98943500,
    20000000, 21160000, 22959000, 24750000, 25492500, 26385000,
    15000, 16500, 17000, 18000, 50000, 54000, 56000, 58000,
    750000, 793521, 861000, 928500, 956500, 990000,
    808500, 833000, 862500, 269500, 278000, 288000, 250000, 79352000, 1587000, 793500]


def eindeutig(folge):
    """Doppelte entfernen, Reihenfolge des ersten Auftretens behalten."""
    gesehen = set()
    ergebnis = []
    for x in folge:
        if x not in gesehen:
            gesehen.add(x)
            ergebnis.append(x)
    return ergebnis


def raster_betraege():
    folge = list(range(401))
    for k in range(121):
        folge += [500 * k, 500 * k + 1, 500 * k + 2, 500 * k + 499, 500 * k + 501]
    folge += [1000000, 1000001, 2500000, 2500001, 7500000, 7500001, 12345000, 12345001, 99999999, 100000000, 100000001,
              1000000000, 1000000001, 9999999999, 10000000000]
    for b in TABELLENBETRAEGE:
        folge += [b - 1, b, b + 1]
    return eindeutig(folge)


def raster_promille():
    return list(range(950, 1151)) + [0, 1, 2, 10, 100, 250, 500, 750, 900, 925, 940, 949, 1151, 1200, 1250, 1500, 1999, 2000, 3000, 10000]


def main():
    out = sys.stdout
    zeilen = []
    # A: Aufrundung auf den nächsthöheren 5-Euro-Betrag
    a_eingaben = list(range(3001)) + raster_betraege() + [i * 123457 for i in range(40)] + \
        [10**12 - 1, 10**12, 10**12 + 1, 10**12 + 499, 10**12 + 500, 10**12 + 501]
    for c in eindeutig(a_eingaben):
        zeilen.append(f"A\t{c}\t{euro_aufrunden_5(c)}\n")
    # F, X: Fortschreibung
    for v in raster_betraege():
        for p in raster_promille():
            zeilen.append(f"F\t{v}\t{p}\t{fortschreiben(v, p)}\n")
            if p % 5 == 0 or p in (1020, 1030, 1035, 1078, 1085):
                zeilen.append(f"X\t{v}\t{p}\t{fortschreiben_strikt(v, p)}\n")
        if len(zeilen) > 20000:
            out.write("".join(zeilen))
            zeilen = []
    # W, B: Beträge
    for f in FELDER:
        zeilen.append(f"W\t{f}\t{WORTLAUT[f]}\n")
        zeilen.append(f"B\t2022\t{f}\t{betrag(f, 2022)}\n")
        for j in range(2023, 2027):
            zeilen.append(f"B\t{j}\t{f}\t{betrag(f, j)}\n")
    # N: für welche Jahre die Verlautbarung (2023 bis 2026) vorliegt
    for j in range(2015, 2031):
        zeilen.append(f"N\t{j}\t{'ja' if 2023 <= j <= 2026 else 'nein'}\n")
    # G: alle Beträge eines Jahres aus den Beträgen des Vorjahres, mit einem Faktor fortgeschrieben
    for j in range(2023, 2027):
        for p in (980, 1000, 1020, 1030, 1035, 1078, 1085):
            for f in FELDER:
                zeilen.append(f"G\t{j}\t{f}\t{p}\t{fortschreiben(betrag(f, j - 1), p)}\n")
    out.write("".join(zeilen))


if __name__ == "__main__":
    main()
