import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Fischereigesetz 2020: Tiroler Fischerkarte ab 14 Jahren

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 15. Dezember 2026, § 16 (`LTI40050113`), § 17 (`LTI40046284`), § 18 (`LTI40045324`), § 28 (`LTI40045334`), § 32 (`LTI40045338`), § 42 (`LTI40046288`); Gesetzesnummer
20000855, ‚Gesetz vom 18. November 2020, mit dem die Fischerei in Tirol geregelt wird (Tiroler Fischereigesetz
2020)‘, LGBl Nr 3/2021. Der Vorgänger (Tiroler Fischereigesetz 2002) tritt nach dem Gesetz außer Kraft; dieser
Vorgänger ist nicht modelliert.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 16 Abs 2:** „Eine Tiroler Fischerkarte darf nur an Personen ausgestellt werden, die das 14. Lebensjahr
  vollendet haben, und fachlich geeignet im Sinn des Abs. 3 sind.“
* **§ 16 Abs 3:** Der Nachweis der fachlichen Eignung kann durch ein Zeugnis über die Fischerprüfung (§ 17) oder die
  Fischereiaufsichtsprüfung (§ 42) erbracht werden (lit a), ebenso durch Zeugnisse und Nachweise nach lit b bis d (Prüfung in
  einem anderen Land, gleichwertige Ausbildung, Facharbeiterprüfung).
* **§ 17 Abs 5:** Zur Fischerprüfung sind Personen zuzulassen, die „im Jahr der Prüfung das 14. Lebensjahr
  vollenden oder vollendet haben“ (nicht modelliert).
* **§ 32 Abs 1 und 2:** Schonzeiten und Brittelmaße setzt die Landesregierung durch Verordnung fest; das Fangen
  während der Schonzeit oder unter dem Brittelmaß ist nach § 32 Abs 2 verboten. Die Schonzeiten selbst sind hier
  nicht modelliert.

## Rechtsprechung

Kein Rechtssatz des VwGH zu §§ 16, 18 Tiroler Fischereigesetz 2020 gefunden. Die Rechtssätze VwGH Ro 2017/03/0012 und 86/03/0134 betreffen Vorgängerfassungen (Tiroler Fischereigesetze 1925, 1952, 2002) und andere Paragraphen. Die einzige gefundene Entscheidung, LVwG Tirol LVwG-2026/50/0987-4 vom 17. 6. 2026 (ECLI:AT:LVWGTI:2026:LVwG.2026.50.0987.4), betrifft den Nachweis der fachlichen Eignung nach § 16; sie ist kein Höchstgericht und wird hier nicht herangezogen (RIS-Abfragen am 17. 12. 2026).

## Befunde

* **Ausstellung erst ab 14 (`tirolKarteVoraussetzungen_unter_vierzehn`):** Die Karte setzt nach § 16 Abs 2 das vollendete
  14. Lebensjahr und die fachliche Eignung voraus. Unter 14 liegen die Voraussetzungen im Modell nicht vor, auch mit Eignung
  und gleich, wie § 18 Abs 1 bewertet ist.
* **Eignung als Tatsache:** `geeignet` übernimmt das Modell als Parameter; ob ein Zeugnis nach § 16 Abs 3 vorliegt,
  wird nicht geprüft.
* **Versagung trotz Voraussetzungen (§ 18 Abs 1, `tirolKarteVoraussetzungen_versagt`):** Die Ausstellung ist trotz
  Vorliegens der Voraussetzungen nach § 16 Personen zu versagen, auf die einer der Versagungsgründe des § 18 Abs 1 lit a
  bis e zutrifft. Weil die Dauer der Versagung zu bemessen ist und der letzte Satz eine Ausnahme bei Unverhältnismäßigkeit
  macht, führt das Modell das Ergebnis von § 18 Abs 1 als Wertung (`versagung`); bei `offen` ist auch das Ergebnis offen
  (`tirolKarteVoraussetzungen_ab_vierzehn`).
* **Begleitfischen unter 14 (§ 28 Abs 2 lit a):** Personen unter 14 Jahren (und Personen mit physischer oder
  psychischer Einschränkung nach lit b) dürfen mit schriftlicher Zustimmung des Fischereiausübungsberechtigten ohne
  die Voraussetzungen nach § 28 Abs 1 fischen, wenn sie von einer Person begleitet werden, die rechtmäßig fischt.
  Das Modell erfasst nur die Ausstellung der Karte, nicht diese Begleitregel.

**Reichweite:** `ja` heißt nur: die in § 16 Abs 2 und § 18 Abs 1 geprüften Voraussetzungen liegen vor; Zuständigkeit
(§ 16 Abs 1), Nachweis (§ 16 Abs 3) und Antrag sind nicht geprüft.

## Nicht modelliert

* § 16 Abs 1, 3 und 4 (Zuständigkeit, Nachweis der Eignung, JAFAT); § 17 (Fischerprüfung, Zulassung ab 14 im Jahr der
  Prüfung); § 18 Abs 1 lit a bis e und die beiden letzten Sätze einzeln (nur als Wertung `versagung`), § 18 Abs 2 und 3 (Einziehung, Verständigung); § 28 (Begleitfischen);
  § 32 (Schonzeiten und Brittelmaße, Verordnung).
-/

-- Modultabelle: Tiroler Fischereigesetz 2020 §§ 16, 18 (Fischerkarte ab 14) | `tirolKarteVoraussetzungen`

namespace AustrianLawLean.TirFischG

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 16 Abs 2 und § 18 Abs 1: Liegen die Voraussetzungen der Ausstellung vor, und steht kein Versagungsgrund entgegen?
`ja` heißt nur das (nicht: dass die Karte ausgestellt wird; Zuständigkeit nach § 16 Abs 1, Nachweis nach § 16 Abs 3 und
Antrag sind nicht geprüft). § 16 Abs 2 verlangt das vollendete 14. Lebensjahr und fachliche Eignung (`geeignet`, Tatsache;
`alter` in vollendeten Jahren). `versagung` ist das Ergebnis von § 18 Abs 1 als Wertung: einer der Gründe lit a bis e liegt
vor, die nach dem vorletzten Satz bemessene Dauer läuft noch, und die Ausnahme des letzten Satzes (Versagung außer Verhältnis)
greift nicht. Die Gründe sind nicht einzeln modelliert. Feststehend schlägt offen: Fehlt Alter oder Eignung, ist das Ergebnis
`nein`, auch wenn `versagung` offen ist. -/
def tirolKarteVoraussetzungen (alter : Nat) (geeignet : Bool) (versagung : Wertung) : Wertung :=
  und (ofBool (decide (14 ≤ alter) && geeignet)) (nicht versagung)

/-- § 16 Abs 2: unter 14 liegen die Voraussetzungen nicht vor, gleich wie § 18 bewertet ist. -/
theorem tirolKarteVoraussetzungen_unter_vierzehn (alter : Nat) (g : Bool) (v : Wertung) (h : alter < 14) :
    tirolKarteVoraussetzungen alter g v = nein := by
  have h3 : ¬ 14 ≤ alter := by omega
  cases v <;> simp [tirolKarteVoraussetzungen, h3, ofBool, und, nicht]

/-- § 16 Abs 2 und § 18 Abs 1: ab 14 mit fachlicher Eignung ist das Ergebnis genau die Verneinung der Versagung. -/
theorem tirolKarteVoraussetzungen_ab_vierzehn (alter : Nat) (v : Wertung) (h : 14 ≤ alter) :
    tirolKarteVoraussetzungen alter true v = nicht v := by
  cases v <;> simp [tirolKarteVoraussetzungen, h, ofBool, und, nicht]

/-- § 18 Abs 1: verlangt § 18 die Versagung, liegen die Voraussetzungen auch ab 14 mit Eignung nicht vor. -/
theorem tirolKarteVoraussetzungen_versagt (alter : Nat) (h : 14 ≤ alter) :
    tirolKarteVoraussetzungen alter true ja = nein := by
  simp [tirolKarteVoraussetzungen, h, ofBool, und, nicht]

example : tirolKarteVoraussetzungen 13 true nein = nein := by decide
example : tirolKarteVoraussetzungen 13 true offen = nein := by decide
example : tirolKarteVoraussetzungen 14 true nein = ja := by decide
example : tirolKarteVoraussetzungen 14 true offen = offen := by decide
example : tirolKarteVoraussetzungen 14 false nein = nein := by decide
example : tirolKarteVoraussetzungen 14 true ja = nein := by decide

end AustrianLawLean.TirFischG
